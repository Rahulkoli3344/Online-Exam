package com.kiranacademy.onlineexam3;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.criterion.Restrictions;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class LoginController 
{
	@Autowired
	SessionFactory factory;
		
	@RequestMapping("/")
	public String showlogin()
	{
		return "login";
	}

	@RequestMapping("showregister")
	public String showregister()
	{
		return "register";
	}
	
	@RequestMapping("validate")
	public ModelAndView validate(String username,
	                             String password,
	                             HttpServletRequest request) {

	    ModelAndView mv = new ModelAndView();

	    Session session = factory.openSession();

	    try {

	        // Admin Login
	        if ("admin".equals(username) && "admin".equals(password)) {

	            mv.setViewName("questionmanagement");
	            mv.addObject("message", "Welcome " + username);

	            return mv;
	        }

	        Users users = session.get(Users.class, username);

	        // User not found
	        if (users == null) {

	            mv.setViewName("login");
	            mv.addObject("message", "User does not exist");

	            return mv;
	        }

	        // User Login
	        if (password.equals(users.getPassword())) {

	            HttpSession httpSession = request.getSession();
	            httpSession.setAttribute("username", username);

	            mv.setViewName("welcome");
	            mv.addObject("message", "Welcome " + username);

	        } else {

	            mv.setViewName("login");
	            mv.addObject("message", "Invalid Password");
	        }

	    } catch (Exception e) {

	        e.printStackTrace();

	        mv.setViewName("login");
	        mv.addObject("message", "Something went wrong");
	    } finally {

	        session.close();
	    }

	    return mv;
	}
	
	@RequestMapping("startExam")
	public ModelAndView startExam(String selectedSubject,HttpServletRequest request)
	{
		System.out.println(selectedSubject);
		
		Session session=factory.openSession();
		//using add()  we add condition , based on which records are fetched from database
		// e.g we want only those records which are having value maths for subject column ( assume selectedsubject is maths)
		//HQL is for all operations
		//List listOfQuestions=session.createCriteria(Questions.class).add(Restrictions.eq("subject",selectedSubject)).list();
	   
	   HttpSession httpsession=request.getSession();
	   httpsession.setAttribute("qno",0);
	   httpsession.setAttribute("timeremaining",121);
	   Query query=session.createQuery("from Questions where subject=:subject order by rand()");
	   query.setParameter("subject",selectedSubject);
	   List<Questions> listOfQuestions=query.list();
		ModelAndView modelAndView=new ModelAndView();
		modelAndView.setViewName("questions");
		modelAndView.addObject("listOfQuestions",listOfQuestions);
		modelAndView.addObject("question",listOfQuestions.get(0));
		 httpsession.setAttribute("allquestions",listOfQuestions);
		 
		 HashMap<Integer,Answer> hashmap=new HashMap<Integer, Answer>();
		 httpsession.setAttribute("submittedDetails",hashmap);
		 
		 httpsession.setAttribute("score",0);
		 httpsession.setAttribute("subject",selectedSubject);
		 
		 
		 
		return modelAndView;
		
	}
}

