package com.portfolio.controller;

import com.portfolio.model.*;
import com.portfolio.repository.*;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

// ── Skills ────────────────────────────────────────────────────────
@RestController
@RequestMapping("/skills")
@CrossOrigin(origins = "*")
@RequiredArgsConstructor
class SkillController {

    private final SkillRepository repo;

    @GetMapping
    public List<Skill> getAll() {
        return repo.findAllByOrderBySortOrderAsc();
    }
}

// ── Experience ────────────────────────────────────────────────────
@RestController
@RequestMapping("/experience")
@CrossOrigin(origins = "*")
@RequiredArgsConstructor
class ExperienceController {

    private final ExperienceRepository repo;

    @GetMapping
    public List<Experience> getAll() {
        return repo.findAllByOrderBySortOrderAsc();
    }
}

// ── Certifications ────────────────────────────────────────────────
@RestController
@RequestMapping("/certifications")
@CrossOrigin(origins = "*")
@RequiredArgsConstructor
class CertificationController {

    private final CertificationRepository repo;

    @GetMapping
    public List<Certification> getAll() {
        return repo.findAll();
    }
}

// ── Contact ───────────────────────────────────────────────────────
@RestController
@RequestMapping("/contact")
@CrossOrigin(origins = "*")
@RequiredArgsConstructor
class ContactController {

    private final ContactMessageRepository repo;

    @PostMapping
    public ResponseEntity<String> sendMessage(@Valid @RequestBody ContactMessage message) {
        repo.save(message);
        return ResponseEntity.ok("Mensaje enviado correctamente");
    }
}
