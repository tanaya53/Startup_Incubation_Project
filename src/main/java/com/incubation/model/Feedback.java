package com.incubation.model;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "feedback")
public class Feedback {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "progress_update_id", nullable = false)
    private ProgressUpdate progressUpdate;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "mentor_id", nullable = false)
    private Mentor mentor;

    @Column(name = "feedback_text", nullable = false, length = 2000)
    private String feedbackText;

    @Column(name = "feedback_date", nullable = false)
    private LocalDateTime feedbackDate;

    public Feedback() {}

    public Feedback(ProgressUpdate progressUpdate, Mentor mentor, String feedbackText, LocalDateTime feedbackDate) {
        this.progressUpdate = progressUpdate;
        this.mentor = mentor;
        this.feedbackText = feedbackText;
        this.feedbackDate = feedbackDate;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public ProgressUpdate getProgressUpdate() {
        return progressUpdate;
    }

    public void setProgressUpdate(ProgressUpdate progressUpdate) {
        this.progressUpdate = progressUpdate;
    }

    public Mentor getMentor() {
        return mentor;
    }

    public void setMentor(Mentor mentor) {
        this.mentor = mentor;
    }

    public String getFeedbackText() {
        return feedbackText;
    }

    public void setFeedbackText(String feedbackText) {
        this.feedbackText = feedbackText;
    }

    public LocalDateTime getFeedbackDate() {
        return feedbackDate;
    }

    public java.util.Date getFeedbackDateAsDate() {
        if (feedbackDate == null) return null;
        return java.sql.Timestamp.valueOf(feedbackDate);
    }

    public void setFeedbackDate(LocalDateTime feedbackDate) {
        this.feedbackDate = feedbackDate;
    }
}
