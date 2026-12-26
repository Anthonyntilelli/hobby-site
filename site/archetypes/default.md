+++
date = '{{ .Date }}'
draft = true
title = '{{ replace .File.ContentBaseName "-" " " | title }}'
author = '{{ site.Params.author }}'
tags = [] <!-- gear, lesson, website, photos, milestone -->
<!-- Select only ONE category -->
categories = [] <!-- ski, improv, tech, other -->
+++
