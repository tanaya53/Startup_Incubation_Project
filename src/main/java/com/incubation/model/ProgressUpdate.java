package com.incubation.model;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "progress_updates")
public class ProgressUpdate {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "startup_id", nullable = false)
    private Startup startup;

    @Column(nullable = false)
    private String title;

    @Column(name = "update_text", nullable = false, length = 2000)
    private String updateText;

    @Column(name = "submission_date", nullable = false)
    private LocalDateTime submissionDate;

    @OneToOne(mappedBy = "progressUpdate", cascade = CascadeType.ALL, fetch = FetchType.EAGER, optional = true)
    private Feedback feedback;

    public ProgressUpdate() {}

    public ProgressUpdate(Startup startup, String title, String updateText, LocalDateTime submissionDate) {
        this.startup = startup;
        this.title = title;
        this.updateText = updateText;
        this.submissionDate = submissionDate;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Startup getStartup() {
        return startup;
    }

    public void setStartup(Startup startup) {
        this.startup = startup;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getUpdateText() {
        return updateText;
    }

    public void setUpdateText(String updateText) {
        this.updateText = updateText;
    }

    public LocalDateTime getSubmissionDate() {
        return submissionDate;
    }

    public java.util.Date getSubmissionDateAsDate() {
        if (submissionDate == null) return null;
        return java.sql.Timestamp.valueOf(submissionDate);
    }

    public void setSubmissionDate(LocalDateTime submissionDate) {
        this.submissionDate = submissionDate;
    }

    public Feedback getFeedback() {
        return feedback;
    }

    public void setFeedback(Feedback feedback) {
        this.feedback = feedback;
    }
}
