+++
# SPDX-FileCopyrightText: 2027 Anthony Tilelli
# SPDX-License-Identifier: "CC-BY-4.0"
# Use "LicenseRef-AllRightsReserved" for copyright
date = '{{ .Date }}'
draft = true
title = '{{ replace .File.ContentBaseName "-" " " | title }}'
author = '{{ site.Params.author.name }}'
tags = [] # gear, lesson, website, photos, milestone
# Select only ONE category
categories = [] # ski, improv, tech, other
comment = true # Controls comment section
+++
