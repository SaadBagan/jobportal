package entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "applications")
public class Application {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne
    @JoinColumn(name = "job_id")
    private Job job;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    private String status; 

    @Temporal(TemporalType.TIMESTAMP)
    private Date appliedDate;

    public int getId() 
    { 
        return id; 
    }
    public void setId(int id) 
    { 
        this.id = id; 
    }

    public Job getJob() 
    { 
        return job; 
    }
    public void setJob(Job job) 
    { 
        this.job = job; 
    }

    public User getUser() 
    { 
        return user; 
    }
    public void setUser(User user) 
    { 
        this.user = user; 
    }

    public String getStatus() 
    { 
        return status; 
    }
    public void setStatus(String status) 
    { 
        this.status = status; 
    }

    public Date getAppliedDate() 
    { 
        return appliedDate; 
    }
    public void setAppliedDate(Date appliedDate) 
    { 
        this.appliedDate = appliedDate; 
    }
}
