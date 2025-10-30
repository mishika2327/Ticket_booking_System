package com.Ticket_Booking_System.service;

import java.time.LocalDate;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.Ticket_Booking_System.model.Booking;
import com.Ticket_Booking_System.repository.BookingRepository;

@Service
public class BookingService {

    @Autowired
    private BookingRepository repo;

    public Booking createBooking(Map<String, String> params) {
        Booking b = new Booking();
        setCommonFields(b, params);
        String mode = params.get("mode");
        double fare = 0.0;
        if ("Train".equalsIgnoreCase(mode)) fare = 250.0;
        else if ("Bus".equalsIgnoreCase(mode)) fare = 150.0;
        else if ("Flight".equalsIgnoreCase(mode)) fare = 3500.0;
        b.setFare(fare);
        return repo.save(b);
    }

    public Booking getBooking(Long id) {
        Optional<Booking> opt = repo.findById(id);
        return opt.orElse(null);
    }

    public Booking updateBooking(Map<String, String> params) {
        String idStr = params.get("id");
        if (idStr == null) throw new IllegalArgumentException("Missing id");
        Long id = Long.parseLong(idStr);
        Booking b = repo.findById(id).orElseThrow(() -> new IllegalArgumentException("Booking not found"));
        setCommonFields(b, params);
        return repo.save(b);
    }

    private void setCommonFields(Booking b, Map<String, String> params) {
        b.setMode(params.get("mode"));
        b.setName(params.get("name"));
        b.setEmail(params.get("email"));
        b.setPhone(params.get("phone"));
        b.setAddress(params.get("address"));

        String dob = params.get("dob");
        if (dob != null && !dob.isBlank()) b.setDob(LocalDate.parse(dob));
        else b.setDob(null);

        String travelDate = params.get("travelDate");
        if (travelDate != null && !travelDate.isBlank()) b.setTravelDate(LocalDate.parse(travelDate));
        else b.setTravelDate(null);

        b.setPresentLocation(params.get("presentLocation"));
        b.setDestination(params.get("destination"));

        String fare = params.get("fare");
        if (fare != null && !fare.isBlank()) {
            try { b.setFare(Double.parseDouble(fare)); } catch (NumberFormatException ex) { }
        }

        // set notes fields
        b.setNotes(params.get("notes"));
        // support both 'additionalNotes' and legacy 'additionalNotes' key if provided
        b.setAdditionalNotes(params.get("additionalNotes"));
    }
}
