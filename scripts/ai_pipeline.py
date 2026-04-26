import sqlite3
# Mock AI integration: SQL -> LLM
def get_context_for_ai(genre):
    conn = sqlite3.connect('bookverse.db')
    cursor = conn.cursor()
    # Pulling data from SQL to feed into a prompt
    cursor.execute("SELECT summary FROM Books WHERE genre=?", (genre,))
    context = " ".join([row[0] for row in cursor.fetchall()])
    return f"Based on these books: {context}, suggest a new one."