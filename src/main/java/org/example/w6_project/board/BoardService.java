package org.example.w6_project.board;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class BoardService {

    @Autowired
    BoardDAO boardDAO;

    public int insertBoard(BoardVO vo) {
        return boardDAO.insertBoard(vo);
    }

    public int deleteBoard(int id) {
        return boardDAO.deleteBoard(id);
    }

    public int updateBoard(BoardVO vo) {
        return boardDAO.updateBoard(vo);
    }

    public BoardVO getBoard(int id) {
        return boardDAO.getBoard(id);
    }

    // BoardService.java

    public List<BoardVO> getBoardList(String key, String word, String viewOrUpdate) {
        // DAO에게 검색 조건들을 그대로 토스합니다.
        return boardDAO.getBoardList(key, word, viewOrUpdate);
    }

    public int increaseView(int id) {
       return boardDAO.increaseView(id);
    }
}