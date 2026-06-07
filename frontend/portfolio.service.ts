// portfolio.service.ts — Angular 21 (Standalone)
import { Injectable, inject } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '../environments/environment';

export interface Skill {
  id: number;
  name: string;
  category: string;
  level: number;
  iconName: string;
}

export interface Experience {
  id: number;
  company: string;
  position: string;
  description: string;
  startDate: string;
  endDate: string | null;
  location: string;
  companyUrl: string;
}

export interface Certification {
  id: number;
  title: string;
  issuer: string;
  issueDate: string;
  certUrl: string;
  badgeUrl: string;
  category: string;
}

export interface ContactForm {
  name: string;
  email: string;
  subject: string;
  message: string;
}

@Injectable({ providedIn: 'root' })
export class PortfolioService {

  private http = inject(HttpClient);
  private api = environment.apiUrl;

  getSkills(): Observable<Skill[]> {
    return this.http.get<Skill[]>(`${this.api}/skills`);
  }

  getExperience(): Observable<Experience[]> {
    return this.http.get<Experience[]>(`${this.api}/experience`);
  }

  getCertifications(): Observable<Certification[]> {
    return this.http.get<Certification[]>(`${this.api}/certifications`);
  }

  sendContact(form: ContactForm): Observable<string> {
    return this.http.post<string>(`${this.api}/contact`, form, {
      responseType: 'text' as 'json'
    });
  }
}
