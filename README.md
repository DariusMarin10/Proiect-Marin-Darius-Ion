TaskMate – Marin Darius-Ion
1. Overview și Scopul Aplicației
TaskMate este o aplicație mobilă dezvoltată în Flutter, integrată cu Firebase, care permite utilizatorilor să își gestioneze task-urile personale. Aplicația oferă autentificare sigură, sincronizare în timp real și o interfață modernă.
2. Public Țintă
Aplicația este destinată studenților și utilizatorilor individuali care doresc să își organizeze activitățile zilnice într-un mod simplu și eficient.
3. Arhitectură Tehnică
Frontend: Flutter (Material Design 3)
Backend: Firebase (Authentication, Cloud Firestore)
State Management: Provider
Persistență locală: shared_preferences
4. Structura Bazei de Date (Firestore)
Structura bazei de date este organizată astfel:
users/{userId}/tasks/{taskId}

Fiecare task conține:
- title (String)
- description (String)
- done (bool)
- createdAt (timestamp)
5. Funcționalități Principale
- Autentificare utilizator (Login / Register / Logout)
- CRUD task-uri (adăugare, editare, ștergere)
- Sincronizare în timp real
- Dark Mode
- Suport multi-limbă (Română / Engleză)
6. Experiența Utilizatorului (UI/UX)
Aplicația respectă principiile Material Design, oferind o experiență intuitivă. Navigarea este clară, iar feedback-ul vizual este oferit prin mesaje și animații simple.
7. Accesibilitate și Internaționalizare
Aplicația suportă schimbarea limbii și dark mode. Tooltips și contrastul culorilor contribuie la accesibilitate.
8. Concluzie
TaskMate este o aplicație complet funcțională care respectă cerințele proiectului, demonstrând utilizarea tehnologiilor moderne pentru dezvoltarea aplicațiilor mobile.

