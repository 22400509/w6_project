package org.example.w6_project.board;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;

@Controller
@RequestMapping(value="/board")
public class BoardController {

    @Autowired
    BoardService boardService;

    // 1. 글 목록 보기 (검색 기능 추가)
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String boardList(Model model,
                            @RequestParam(value="key", required=false) String key,
                            @RequestParam(value="word", required=false) String word,
                            @RequestParam(value="viewOrUpdate", required=false) String viewOrUpdate) {

        // 파라미터들을 Service로 넘겨줍니다.
        model.addAttribute("list", boardService.getBoardList(key, word, viewOrUpdate));

        return "board/list";
    }

    // [추가] 2. 글 상세 보기 (View)
    @RequestMapping(value = "/view/{id}", method = RequestMethod.GET)
    public String boardView(@PathVariable("id") int id, Model model) {
        boardService.increaseView(id);
        BoardVO boardVO = boardService.getBoard(id);
        model.addAttribute("u", boardVO);
        return "board/view";
    }

    // 3. 글 쓰기 폼 이동
    @RequestMapping(value = "/add", method = RequestMethod.GET)
    public String addPost() {
        return "board/write";
    }

    // [수정] 4. 글 저장 처리 (파일 업로드 포함)
    @RequestMapping(value = "/addok", method = RequestMethod.POST)
    public String addPostOK(BoardVO vo,
                            @RequestParam(value="photo", required=false) MultipartFile file,
                            HttpServletRequest request) {

        // 파일 처리 로직 호출
        String filename = uploadFile(file, request);
        vo.setImage(filename); // 업로드된 파일명을 VO에 세팅

        if(boardService.insertBoard(vo) == 0)
            System.out.println("글쓰기 실패");
        else
            System.out.println("글쓰기 성공");

        return "redirect:list";
    }

    // 5. 글 수정 폼 이동
    @RequestMapping(value = "/editform/{id}", method = RequestMethod.GET)
    public String editPost(@PathVariable("id") int id, Model model) {
        BoardVO boardVO = boardService.getBoard(id);
        model.addAttribute("u", boardVO);
        return "board/edit";
    }

    // [수정] 6. 글 수정 처리 (파일 수정 포함)
    @RequestMapping(value = "/editok", method = RequestMethod.POST)
    public String editPostOK(BoardVO vo,
                             @RequestParam(value="photo", required=false) MultipartFile file,
                             HttpServletRequest request) {

        // 새 파일이 들어왔는지 확인
        String filename = uploadFile(file, request);

        // 새 파일이 있으면 교체, 없으면 기존 파일명 유지 (BoardDAO에서 처리하거나 여기서 처리)
        // 여기서는 간단하게 새 파일이 있을 때만 setImage 실행
        if (filename != null && !filename.isEmpty()) {
            vo.setImage(filename);
        } else {
            // 새 파일이 없으면 기존 파일명을 그대로 써야 함.
            // form에서 hidden으로 보낸 image 값이 vo에 이미 들어있다면 이 else문은 필요 없음
        }

        if(boardService.updateBoard(vo) == 0)
            System.out.println("데이터 수정 실패");
        else
            System.out.println("데이터 수정 성공");

        return "redirect:list";
    }

    // 7. 글 삭제 처리
    @RequestMapping(value = "/deleteok/{id}", method = RequestMethod.GET)
    public String deletePost(@PathVariable("id") int id) {
        if(boardService.deleteBoard(id) == 0)
            System.out.println("데이터 삭제 실패");
        else
            System.out.println("데이터 삭제 성공");

        return "redirect:../list";
    }

    // [공통] 파일 업로드 처리 메소드
    private String uploadFile(MultipartFile file, HttpServletRequest request) {
        if (file == null || file.isEmpty()) return null;

        String originalFileName = file.getOriginalFilename();

        // 저장 경로: webapp/resources/upload 폴더
        String realPath = request.getServletContext().getRealPath("/resources/upload");

        // 폴더가 없으면 생성
        File dir = new File(realPath);
        if (!dir.exists()) dir.mkdirs();

        try {
            // 서버에 파일 저장
            file.transferTo(new File(realPath + File.separator + originalFileName));
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
        return originalFileName; // 저장된 파일명 반환
    }
}