package com.example.requestapp.dto.workrequest;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public class WorkRequestCreateDto {

    @NotBlank(message = "제목을 입력하세요.")
    @Size(max = 200, message = "제목은 200자 이하로 입력하세요.")
    private String title;

    @NotBlank(message = "요청 내용을 입력하세요.")
    private String description;

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
