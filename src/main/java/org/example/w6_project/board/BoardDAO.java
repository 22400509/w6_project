package org.example.w6_project.board;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class BoardDAO {

    @Autowired
    private JdbcTemplate template;

    public void setTemplate(JdbcTemplate template) {
        this.template = template;
    }

    private final String BOARD_INSERT = "insert into BOARD (title, writer, content, category, is_public, image) values (?,?,?,?,?,?)";
    private final String BOARD_UPDATE = "update BOARD set title=?, writer=?, content=?, category=?, is_public=?, image=? where id=?";
    private final String BOARD_DELETE = "delete from BOARD where id=?";
    private final String BOARD_GET = "select * from BOARD where id=?";
    private final String BOARD_LIST = "select * from BOARD order by regdate desc";

    public int insertBoard(BoardVO vo) {
        return template.update(BOARD_INSERT,
                vo.getTitle(), vo.getWriter(), vo.getContent(),
                vo.getCategory(), vo.getIs_public(), vo.getImage());
    }

    public int deleteBoard(int id) {
        return template.update(BOARD_DELETE, id);
    }

    public int updateBoard(BoardVO vo) {
        return template.update(BOARD_UPDATE,
                vo.getTitle(), vo.getWriter(), vo.getContent(),
                vo.getCategory(), vo.getIs_public(), vo.getImage(), vo.getId());
    }

    public BoardVO getBoard(int id) {
        return template.queryForObject(BOARD_GET, new Object[]{id}, new BoardRowMapper());
    }

    public List<BoardVO> getBoardList(String key, String word, String viewOrUpdate) {
        String sql = "select * from BOARD ";

        // 1. 검색어 처리
        if (word != null && !word.isEmpty()) {
            // [주의] 띄어쓰기 중요! " WHERE "
            sql += " WHERE " + key + " LIKE '%" + word + "%' ";
        }

        // 2. 정렬 처리
        if ("viewH".equals(viewOrUpdate)) {
            // 조회수 높은 순 (DB 컬럼명이 'cnt'인지 'view'인지 꼭 확인! 에러 메시지상 'view'였습니다)
            sql += " order by view desc";
        } else if ("viewL".equals(viewOrUpdate)) {
            sql += " order by view asc";
        } else {
            // 기본값: 최신순
            sql += " order by regdate desc";
        }

        // [디버깅용] 서버 로그에서 쿼리 확인 가능
        System.out.println("생성된 SQL: " + sql);

        return template.query(sql, new BoardRowMapper());
    }

    public int increaseView(int id) {
        String sql = "update BOARD set view=view+1 where id=?";
        return template.update(sql, id);
    }
}

// DB 결과를 VO에 매핑해주는 클래스
class BoardRowMapper implements RowMapper<BoardVO> {
    @Override
    public BoardVO mapRow(ResultSet rs, int rowNum) throws SQLException {
        BoardVO vo = new BoardVO();
        vo.setId(rs.getInt("id"));
        vo.setTitle(rs.getString("title"));
        vo.setWriter(rs.getString("writer"));
        vo.setContent(rs.getString("content"));
        vo.setCategory(rs.getString("category"));
        vo.setIs_public(rs.getString("is_public"));
        vo.setRegdate(rs.getDate("regdate"));
        vo.setView(rs.getInt("view"));

        vo.setImage(rs.getString("image"));
        return vo;
    }
}