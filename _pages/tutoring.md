---
layout: page
title: 과외 수강신청
title-en: Tutoring
date: 2026-12-30
form: https://forms.gle/Hnazmni9ZW1PR5sy6 # 모든 카드가 여는 신청서. 과목별로 다르게 하려면 _data/tutoring.yml에 form을 적으면 그쪽이 우선합니다.
---

<style>
  ul li:not(:last-child) {
  margin-bottom: 0.5em;
}
</style>

<div class="lang-ko">
<ul>
<li>카드를 클릭하면 신청서가 열립니다.</li>
<li>과외는 제 일정이 허락하는 범위에서 진행되므로, 자리가 나는 순서대로 연락드리겠습니다.</li>
<li>비대면으로 진행되며, 정리 노트를 제공해 드립니다. 내용 구성은 조율 가능합니다.</li>
<li>시범 과외를 받아보시고 수강을 결정하실 수 있습니다.</li>
</ul>

</div>
<div class="lang-en">
<p>Only available in Korean; 상단의 토글을 클릭하여 언어 설정으로 한국어로 바꿔주세요.</p>
</div>

<div class="index-cards">
{% for course in site.data.tutoring %}
  {% assign form = course.form | default: page.form %}
  <a class="index-card" href="{{ form }}" target="_blank" rel="noopener">
    <div class="index-card-inner">
    <h2 class="index-card-title lang-ko">{{ course.title }}</h2>
    <h2 class="index-card-title lang-en">{{ course.title-en }}</h2>
    {% if course.banner %}<div class="index-card-banner">{{ course.banner }}</div>{% endif %}
    {% if course.summary and course.summary != "" %}<p class="index-card-body lang-ko">{{ course.summary }}</p>{% endif %}
    {% if course.summary-en and course.summary-en != "" %}<p class="index-card-body lang-en">{{ course.summary-en }}</p>{% endif %}
    {% if course.price %}<p class="index-card-meta lang-ko">{% if course.hours == 1.5 %}1시간 30분{% else %}{{ course.hours }}시간{% endif %} · 회당 {{ course.price }}만원 · {% if course.min_sessions > 1 %}최소 {{ course.min_sessions }}회{% else %}1회부터{% endif %}</p>{% endif %}
    </div>
  </a>
{% endfor %}
</div>
