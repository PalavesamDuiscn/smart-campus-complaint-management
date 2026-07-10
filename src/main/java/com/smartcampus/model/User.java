package com.smartcampus.model;
public record User(long id, String name, String email, String passwordHash, Role role) { }
