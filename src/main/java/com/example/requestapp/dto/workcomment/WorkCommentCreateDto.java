package com.example.requestapp.dto.workcomment;

import jakarta.validation.constraints.NotBlank;

public class WorkCommentCreateDto {

    @NotBlank(message = "댓글 내용을 입력하세요.")
    private String content;

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }
}
