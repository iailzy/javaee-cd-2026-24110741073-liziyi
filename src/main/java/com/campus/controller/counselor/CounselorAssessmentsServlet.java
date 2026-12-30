package com.campus.controller.counselor;

import com.campus.controller.BaseServlet;
import com.campus.dao.AssessmentDAO;
import com.campus.model.Assessment;
import com.campus.service.AssessmentCatalog;
import com.campus.util.WebUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/counselor/assessments")
public class CounselorAssessmentsServlet extends BaseServlet {
    private final AssessmentDAO assessmentDAO = new AssessmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        long assessmentId = WebUtil.longParam(request, "id");
        try {
            Assessment selected = assessmentId > 0
                    ? assessmentDAO.findForCounselor(assessmentId)
                    : null;
            request.setAttribute("assessments", assessmentDAO.findAllForCounselor());
            request.setAttribute("selected", selected);
            if (selected != null) {
                request.setAttribute("definition", AssessmentCatalog.find(selected.getType()));
                request.setAttribute("options", AssessmentCatalog.OPTIONS);
            }
            request.setAttribute("pageTitle", "测评风险关注");
            request.setAttribute("pageKicker", "学生心理测评");
            request.setAttribute("activeNav", "assessments");
            view(request, response, "counselor/assessments");
        } catch (SQLException exception) {
            throw databaseError(exception);
        }
    }

}
