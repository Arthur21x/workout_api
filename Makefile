run:
	@uvicorn workout_api.main:app --reload

create-migrations:
	@if exist .venv\Scripts\activate.bat ( \
		call .venv\Scripts\activate.bat && alembic revision --autogenerate -m $(d) \
	) else ( \
		echo "Ative seu ambiente virtual primeiro!" \
	)

run-migrations:
	@alembic upgrade head