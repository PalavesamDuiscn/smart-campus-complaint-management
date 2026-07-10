package com.smartcampus.model;
import java.time.LocalDateTime;
public record Complaint(long id,long userId,String studentName,ComplaintCategory category,String description,String location,ComplaintStatus status,String assignedTo,LocalDateTime createdAt,LocalDateTime updatedAt) { }
