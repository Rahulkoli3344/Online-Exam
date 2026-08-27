package com.kiranacademy.onlineexam3;

import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class QuestionController {

    @Autowired
    private SessionFactory factory;

    @RequestMapping("endexam")
    public ModelAndView endexam(HttpServletRequest request) {
        HttpSession httpSession = request.getSession();
        @SuppressWarnings("unchecked")
        HashMap<Integer, Answer> hashmap = (HashMap<Integer, Answer>) httpSession.getAttribute("submittedDetails");
        
        ModelAndView modelAndView = new ModelAndView();
        if (hashmap == null) {
            modelAndView.setViewName("welcome");
            return modelAndView;
        }

        Collection<Answer> allAnswers = hashmap.values();
        int scoreCount = 0;

        for (Answer answer : allAnswers) {
            if (answer.getOriginalAnswer() != null && answer.getOriginalAnswer().equals(answer.getSubmittedAnswer())) {
                scoreCount++;
            }
        }

        // Save Score to Database safely using try-with-resources
        String username = (String) httpSession.getAttribute("username");
        String subject = (String) httpSession.getAttribute("selectedSubject");
        
        if (username != null && subject != null) {
            Score scoreObj = new Score();
            scoreObj.setUsername(username);
            scoreObj.setSubject(subject);
            scoreObj.setMarks(scoreCount);

            try (Session session = factory.openSession()) {
                Transaction tx = session.beginTransaction();
                session.saveOrUpdate(scoreObj);
                tx.commit();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        modelAndView.setViewName("score"); // Refers to the streamlined scoreboard JSP below
        modelAndView.addObject("finalscore", scoreCount);
        modelAndView.addObject("allAnswers", allAnswers);
        
        // Clean session state securely after test submission
        httpSession.removeAttribute("submittedDetails");
        httpSession.removeAttribute("allquestions");
        
        return modelAndView;
    }

    @RequestMapping("next")
    public ModelAndView nextQuestion(HttpServletRequest request) {
        return navigateQuestions(request, 1);
    }

    @RequestMapping("previous")
    public ModelAndView previousQuestion(HttpServletRequest request) {
        return navigateQuestions(request, -1);
    }

    private ModelAndView navigateQuestions(HttpServletRequest request, int step) {
        ModelAndView modelAndView = new ModelAndView("questions");
        HttpSession httpSession = request.getSession();
        
        @SuppressWarnings("unchecked")
        List<Questions> list = (List<Questions>) httpSession.getAttribute("allquestions");
        Integer currentQnoIndex = (Integer) httpSession.getAttribute("qno");

        if (list == null || currentQnoIndex == null) {
            modelAndView.setViewName("welcome");
            return modelAndView;
        }

        int nextIndex = currentQnoIndex + step;
        
        // Boundaries verification
        if (nextIndex >= 0 && nextIndex < list.size()) {
            httpSession.setAttribute("qno", nextIndex);
            Questions question = list.get(nextIndex);
            modelAndView.addObject("question", question);

            @SuppressWarnings("unchecked")
            HashMap<Integer, Answer> hashmap = (HashMap<Integer, Answer>) httpSession.getAttribute("submittedDetails");
            String previousAnswer = "";
            if (hashmap != null && hashmap.containsKey(question.getQno())) {
                previousAnswer = hashmap.get(question.getQno()).getSubmittedAnswer();
            }
            modelAndView.addObject("previousAnswer", previousAnswer);
        } else {
            // Keep on current question if attempting to go out of bounds
            Questions question = list.get(currentQnoIndex);
            modelAndView.addObject("question", question);
            modelAndView.addObject("message", step > 0 ? "You are on the last question." : "You are on the first question.");
        }

        return modelAndView;
    }

    @RequestMapping("saveResponse")
    public void saveResponse(Answer answer, HttpServletRequest request) {
        HttpSession httpSession = request.getSession();
        @SuppressWarnings("unchecked")
        List<Questions> list = (List<Questions>) httpSession.getAttribute("allquestions");

        if (list == null) return;

        for (Questions q : list) {
            if (q.getQno() == answer.getQno()) {
                answer.setOriginalAnswer(q.getAnswer());
                break;
            }
        }

        @SuppressWarnings("unchecked")
        HashMap<Integer, Answer> hashmap = (HashMap<Integer, Answer>) httpSession.getAttribute("submittedDetails");
        if (hashmap != null) {
            hashmap.put(answer.getQno(), answer);
        }
    }
}