package com.example.requestapp.service;

import com.example.requestapp.domain.User;
import com.example.requestapp.domain.WorkComment;
import com.example.requestapp.domain.WorkRequest;
import com.example.requestapp.dto.workcomment.WorkCommentCreateDto;
import com.example.requestapp.dto.workcomment.WorkCommentResponseDto;
import com.example.requestapp.repository.WorkCommentRepository;
import java.util.List;
import java.time.format.DateTimeFormatter;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class WorkCommentService {

    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private final WorkCommentRepository workCommentRepository;

    public WorkCommentService(WorkCommentRepository workCommentRepository) {
        this.workCommentRepository = workCommentRepository;
    }

    public List<WorkCommentResponseDto> getComments(Long workRequestId) {
        return workCommentRepository.findByWorkRequestIdOrderByCreatedAtAsc(workRequestId)
                .stream()
                .map(comment -> new WorkCommentResponseDto(
                        comment.getId(),
                        comment.getContent(),
                        comment.getAuthor().getName(),
                        comment.getCreatedAt().format(DATE_TIME_FORMATTER)
                ))
                .toList();
    }

    @Transactional
    public void create(WorkRequest workRequest, WorkCommentCreateDto dto, User author) {
        workCommentRepository.save(new WorkComment(dto.getContent(), workRequest, author));
    }
}
