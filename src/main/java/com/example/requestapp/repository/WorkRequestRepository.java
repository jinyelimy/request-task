package com.example.requestapp.repository;

import com.example.requestapp.domain.WorkRequest;
import com.example.requestapp.domain.WorkRequestStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WorkRequestRepository extends JpaRepository<WorkRequest, Long> {

    Page<WorkRequest> findByTitleContainingIgnoreCaseAndStatus(String keyword, WorkRequestStatus status, Pageable pageable);

    Page<WorkRequest> findByTitleContainingIgnoreCase(String keyword, Pageable pageable);
}
