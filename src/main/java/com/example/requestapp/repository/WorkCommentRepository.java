package com.example.requestapp.repository;

import com.example.requestapp.domain.WorkComment;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WorkCommentRepository extends JpaRepository<WorkComment, Long> {

    List<WorkComment> findByWorkRequestIdOrderByCreatedAtAsc(Long workRequestId);
}
