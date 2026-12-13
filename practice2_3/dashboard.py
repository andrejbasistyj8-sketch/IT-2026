import pandas as pd
import streamlit as st
from app import init_db, search, event_rows, THRESHOLD

st.title('Облік інцидентів служби ІТ-підтримки')
st.caption('Навчальні синтетичні дані')
init_db()
query = st.text_input('Пошук за назвою')
st.dataframe(pd.DataFrame(search(query), columns=['ID','Назва','sla_hours']), hide_index=True)
st.subheader('Події та порогові попередження')
st.caption(f'Поріг: {THRESHOLD} (response_hours)')
rows = pd.DataFrame(event_rows(), columns=['ID','Об’єкт','Дата','response_hours','Статус'])
st.dataframe(rows, hide_index=True)
st.subheader('Кількість подій за об’єктами')
st.bar_chart(rows.groupby('Об’єкт').size())
