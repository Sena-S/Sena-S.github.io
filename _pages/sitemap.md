---
layout: archive
title: "Sitemap"
permalink: /sitemap/
author_profile: true
---

{% include base_path %}

- [Home]({{ base_path }}/)
- [Talks]({{ base_path }}/talks/)
{%- assign talks = site.talks | sort: "date" | reverse %}
{%- for talk in talks %}
  - {{ talk.date | date: "%Y/%m/%d" }} [{{ talk.title }}]({{ base_path }}{{ talk.url }})
{%- endfor %}
- [CV]({{ base_path }}/cv/)
- [Blog]({{ base_path }}/year-archive/)
{%- for post in site.posts %}
  - {{ post.date | date: "%Y/%m/%d" }} [{{ post.title }}]({{ base_path }}{{ post.url }})
{%- endfor %}
