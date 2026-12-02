# GitHub upload plan — 6 commits

Run these commands from the project root after creating an empty GitHub repository.

```bash
git init
git branch -M main
git add README.md docs/project_brief.md docs/database_documentation.md
git commit -m "docs: add project brief and database documentation"

git add database/01_create_tables.sql
git commit -m "feat(db): create delivery management schema"

git add database/02_insert_data.sql
git commit -m "data: add fictional delivery sample dataset"

git add database/03_constraints.sql
git commit -m "feat(db): add integrity constraints and indexes"

git add queries/
git commit -m "feat(sql): add operational and business analysis queries"

git add docs/ results/ presentation/
git commit -m "docs: add ERD, reports, presentation and query results"

git remote add origin https://github.com/YOUR_USERNAME/delivery-service-management-system.git
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username. If the remote repository already contains a README or commits, create it empty or reconcile histories before pushing.
