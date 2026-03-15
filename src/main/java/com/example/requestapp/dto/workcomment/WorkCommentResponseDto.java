package com.example.requestapp.dto.workcomment;

public class WorkCommentResponseDto {

    private final Long id;
    private final String content;
    private final String authorName;
    private final String createdAt;

    public WorkCommentResponseDto(Long id, String content, String authorName, String createdAt) {
        this.id = id;
        this.content = content;
        this.authorName = authorName;
        this.createdAt = createdAt;
    }

    public Long getId() {
        return id;
    }

    public String getContent() {
        return content;
    }

    public String getAuthorName() {
        return authorName;
    }

    public String getCreatedAt() {
        return createdAt;
    }
}
