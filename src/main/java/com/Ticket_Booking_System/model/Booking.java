package com.Ticket_Booking_System.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.time.LocalDate;

@Entity
@Table(name = "booking")
public class Booking {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String mode;

    @NotBlank
    private String name;

    @Email
    private String email;

    @NotBlank
    @Pattern(regexp = "^[6-9]\\d{9}$")
    private String phone;

    private String address;

    private LocalDate dob;

    private String destination;

    @FutureOrPresent
    private LocalDate travelDate;

    @NotBlank
    private String presentLocation;

    private double fare;

    @Column(columnDefinition = "TEXT")
    private String notes;

    @Column(columnDefinition = "TEXT")
    private String additionalNotes;

    public Booking() {}

    public Booking(Long id, String mode, String name, String email, String phone, String address,
                   LocalDate dob, String destination, LocalDate travelDate, String presentLocation,
                   double fare, String notes, String additionalNotes) {
        this.id = id;
        this.mode = mode;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.address = address;
        this.dob = dob;
        this.destination = destination;
        this.travelDate = travelDate;
        this.presentLocation = presentLocation;
        this.fare = fare;
        this.notes = notes;
        this.additionalNotes = additionalNotes;
    }

    // getters and setters

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getMode() { return mode; }
    public void setMode(String mode) { this.mode = mode; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public LocalDate getDob() { return dob; }
    public void setDob(LocalDate dob) { this.dob = dob; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    public LocalDate getTravelDate() { return travelDate; }
    public void setTravelDate(LocalDate travelDate) { this.travelDate = travelDate; }

    public String getPresentLocation() { return presentLocation; }
    public void setPresentLocation(String presentLocation) { this.presentLocation = presentLocation; }

    public double getFare() { return fare; }
    public void setFare(double fare) { this.fare = fare; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public String getAdditionalNotes() { return additionalNotes; }
    public void setAdditionalNotes(String additionalNotes) { this.additionalNotes = additionalNotes; }
}
