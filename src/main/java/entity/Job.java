package entity;

import javax.persistence.*;
import java.util.List;

@Entity
@Table(name = "jobs")
public class Job {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String title;

    @Column(length = 3000)
    private String description;

    private String location;

    private String type;  
    
    private String status; 

    @ManyToOne
    @JoinColumn(name = "company_id")
    private Company company;

    @OneToMany(mappedBy = "job")
    private List<Application> applications;

    public int getId() 
    { 
        return id; 
    }
    public void setId(int id) 
    { 
        this.id = id; 
    }

    public String getTitle() 
    { 
        return title; 
    }
    public void setTitle(String title) 
    { 
        this.title = title; 
    }

    public String getDescription() 
    { 
        return description; 
    }
    public void setDescription(String description) 
    { 
        this.description = description; 
    }

    public String getLocation() 
    { 
        return location; 
    }
    public void setLocation(String location) 
    { 
        this.location = location; 
    }

    public String getType() 
    { 
        return type; 
    }
    public void setType(String type) 
    { 
        this.type = type; 
    }

    public String getStatus() 
    { 
        return status; 
    }
    public void setStatus(String status) 
    { 
        this.status = status; 
    }

    public Company getCompany() 
    { 
        return company; 
    }
    public void setCompany(Company company) 
    { 
        this.company = company; 
    }

    public List<Application> getApplications() 
    { 
        return applications; 
    }
    public void setApplications(List<Application> applications) 
    { 
        this.applications = applications; 
    }
}
