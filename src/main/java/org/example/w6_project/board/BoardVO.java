package org.example.w6_project.board;

import lombok.Data; // 롬복 필수
import java.util.Date;

@Data
public class BoardVO {
    private int id;
    private String title;
    private String writer;
    private String content;
    private String category;
    private String is_public;
    private Date regdate;
    private int view;
    private String image; // 파일명 저장용
}