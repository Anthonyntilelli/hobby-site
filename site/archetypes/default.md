+++
# SPDX-FileCopyrightText: 2027 Anthony Tilelli
# SPDX-License-Identifier: "CC-BY-4.0"
date = '{{ .Date }}'
draft = true
title = '{{ replace .File.ContentBaseName "-" " " | title }}'
author = '{{ site.Params.content.author }}'
# TODO: Fill out description
description = "TODO"
tags = [] # gear, lesson, website, photos, milestone
# Select only ONE category
categories = [] # ski, improv, tech, other
+++
