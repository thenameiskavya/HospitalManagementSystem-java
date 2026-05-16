package com.servlet;

import com.dao.HospitalDAO;
import com.model.Patient;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddPatientServlet")

public class AddPatientServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private HospitalDAO dao;

    // Initialize DAO
    @Override
    public void init() throws ServletException {

        dao = new HospitalDAO();

        System.out.println("AddPatientServlet Initialized");
    }

    // Load Add Patient Page
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int nextId = dao.getNextPatientId();

        request.setAttribute("nextId", nextId);

        request.getRequestDispatcher("patientadd.jsp")
               .forward(request, response);
    }

    // Handle Form Submission
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // Get Form Data
            int patientId =
                    Integer.parseInt(
                            request.getParameter("patientId"));

            String patientName =
                    request.getParameter("patientName");

            int age =
                    Integer.parseInt(
                            request.getParameter("age"));

            String gender =
                    request.getParameter("gender");

            String ailment =
                    request.getParameter("ailment");

            // If user selects Other
            if ("Other".equals(ailment)) {

                ailment =
                        request.getParameter("otherAilment");
            }

            String assignedDoctor =
                    request.getParameter("assignedDoctor");

            String dateValue =
                    request.getParameter("admissionDate");

            Date admissionDate =
                    Date.valueOf(dateValue);

            // Create Patient Object
            Patient patient = new Patient();

            patient.setPatientID(patientId);
            patient.setPatientName(patientName);
            patient.setAge(age);
            patient.setGender(gender);
            patient.setAilment(ailment);
            patient.setAssignedDoctor(assignedDoctor);
            patient.setAdmissionDate(admissionDate);

            // Save Patient
            boolean status =
                    dao.addPatient(patient);

            if (status) {

                request.setAttribute(
                        "message",
                        "Patient Added Successfully!");

            } else {

                request.setAttribute(
                        "message",
                        "Failed to Add Patient!");
            }

        } catch (NumberFormatException e) {

            request.setAttribute(
                    "message",
                    "Invalid Number Format!");

        } catch (IllegalArgumentException e) {

            request.setAttribute(
                    "message",
                    "Invalid Date Format!");

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "message",
                    "Error : " + e.getMessage());
        }

        // Load Next Patient ID
        int nextId = dao.getNextPatientId();

        request.setAttribute("nextId", nextId);

        // Return to JSP Page
        request.getRequestDispatcher("patientadd.jsp")
               .forward(request, response);
    }
}