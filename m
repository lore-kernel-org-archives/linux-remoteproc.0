Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013009;
	b=pUgf5fvPwqjdAEwz2oaOONdVeCk3pxe/hUUVSme7M383VCVRy8zZhBdZh23IdTkY2VcW
	 9QsF9w19NSGD7iZ0WN1OjYlwDyRYCo72P0VdHVNaS2BZpTQDXug4LYl8vAbhjUPPgABjI
	 ggg8TqrKAjwiUyKwtUKFTF+U40KIXFClA/2upta7exE8WqobWigc31b39HjJxsae/O8rE
	 NlHvsUe40gTPNTcASIJUUGdJAhIuSlrwpJEdRzr6FJ/ClIGyoTeATV5ijj1UYwSZA9XHL
	 G4Lts8/ZZor/0GKjntbkokmYUKIWktWymrt+slp0iNsnh0TjAi6w0EDJ6tudG+IW7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=moEnNSp2v9Fn0HmtjHrp+9KBNZ+EGvTuJXx72djrS4U=;
	b=B235tw0fZXdF2ptNaag0nJHfbP3mwYVUB7PT/tWEXBsKGiOveM6N4LM8giCfkUn5iYk0
	 w3tIKjK6cTb2eB/b3k4LNl55fNX4RGD0DHw09WIDurwTMqXlgt4Z/hkUYxEgLp+M72imm
	 JTK6aLNCJsQhhCmedRluatkaRwQQMwtzOI2cpExZbiobD3OJI5q3DQZteAS5G+EwySyK6
	 QGk68zvGNzibBlT62U+wOiEr0azCFQ+UPSbmJn8k2eyoKU6zBgS85k/3xhiK2u7gTtTIJ
	 574FCMxAvmmYfRzx+kCpq6Q97leMo23Wgr9HOGEhsAuRaaH1M3GTniKHDEJiPD/3d9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VABiuSUS;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738DC606A31A
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 08:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VABiuSUS
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1058487a12.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 00:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013009; x=1798617809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=moEnNSp2v9Fn0HmtjHrp+9KBNZ+EGvTuJXx72djrS4U=;
        b=VABiuSUSSAmqtB03xIUhN7Wsu7d5QU37S29zRSScY1Wyk4HQUhpAK+jXL/AO5wxIM6
         2OECHTyZbaFGYcQyu7eExshqDy5n6yvCmJOBPoukjBHpTJ2RmG+w/TIESfJRmTbe2GJV
         WHd5tEaVcLDvTuEla+NOXPIlyNEqBSYydt5VGAS2XIDsr/sNzTcHOBHOnKyWuEmevUIf
         J/h1yWkbe/Cb1ARYV5afEW26WkptNuRwp5ZQ9EDf0ioPdqcbWqzCHpaIin4dNuF+XsPY
         c035c9pAg5ZiL8STXGaA+3cbiuW+aIWAC2Oe2BRcvruzEKNF38sDEHWkAxEkZog/DwYM
         MLeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013009; x=1798617809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=moEnNSp2v9Fn0HmtjHrp+9KBNZ+EGvTuJXx72djrS4U=;
        b=xs4SWU+781ssyteztHGBjkL/bcoVOwPk5Dr2rBZkAm9hMSUgjexY+Wdckv7pJFnTLY
         H8mcJF18cBcWa+KSHTEKoklbrIJqfY62FhzVEUBhlF81Ex22eYdFVCBFwLiMLoJG4227
         RD3EeSrmBsbl8/LMKRdGmUKEnnmTzu2ph8DzxtVRdEB1YBNn+JoqY81OqqsK/6ss3ogj
         4bOXaKB2byq8WsFF5YGkaefzAFdkLgcUh/ChV7RPLS3TRAMw/njV9YxVD2Ir/iFA4vwv
         TKeXAF2RU7WOBQqXiOI6VGaI/dmAZZlcP3nJQEwDnmKavZLwn/BW3aoYpDVbmLVzYexS
         10hw==
X-Forwarded-Encrypted: i=1; AL+hErGThyuYBzAuAuLjQ2MmUG+j0pd2lOhfgJEqKY7ZQuR70s8BdRmohFNU8PiHVcj551Vx0dsR6C/AB01UJKcZofTw@vger.kernel.org
X-Gm-Message-State: AB4q+uEuCmYFjgxqKbX5psHXmtL/QseVAVm+5MvDW8CXF3Ce8tjAvLK+
	WMcvuIyulTrLC1tU9BXNJllNN9v9rdTHDlg+taqSK63HfVSvDNYwi39k
X-Gm-Gg: AZFdTZdMFdk7ckwSH9hdV17nuuVoty0rjRdvMDBnbZd4wW7DnELhodRyVrIebv9vMM7
	7QvOiWspOvMfs+Yiq4TwKdhq6ODi1jlY/fu61ykKAcbMv7c6qECwqsdpefyTILdyxhj/E8wGY8l
	tHehU+w2dMI3+vlS85HilWbxhRjyz/gqPfqWX7ay0mX3xd3Iwk7vL7rX2ae73S8K85czFQe/vVF
	JP9bL6v4jHLBvBz/4Y2TkcBNdsWFC1JdD/D/vNOkq7AgV125nB7adhOZQViVnLIuMPpdDzoCVhA
	06+HVYgzEOlGuyb+Vo/UFtuYoRt/6vlTvThtT9BqtAxnj84uJpnqEO+OgYBIfjdrKVWUGorjMfC
	Q7p57HH5SY75+veiJyPIRjqBp1dVA5AuD9JvjceZuEV1irB3cOyNjIv9PM18AY5yKBtliUzQT9C
	DI5CEwQgc26d2fHGEdjhPANjCRBNfDEzHMX+0J3bWor1DWX/GlQ7rfRB6QgWVXLkj+eu3kso3AM
	WmTS6kG05ZKnagAhqpitX5BRt1cZLP5Q+COVvZxwwwpSc2iQx59MLawf5LZmROeDFGQlUVY9mP8
	mgWGPFuQTDs5aU8hCzZ2ukgV5bjEMrXl+YwqdM4UZZXPX/iKCZ2jE8BCLCEpEzTrfxQHOBjKCkp
	jKeM6ISW30tddEvc=
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr4279868a91.30.1798013008501;
        Wed, 23 Dec 2026 00:03:28 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:28 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 0/3] remoteproc: core: Fix the error unwind paths
Date: Wed, 23 Dec 2026 16:03:16 +0800
Message-Id: <20261223080319.1633948-1-hyz3367@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patches v2 1/4 and 2/4 have been applied by Mathieu Poirier. v3 1/3 and
2/3 correspond to v2 3/4 and 4/4, respectively. And v3 3/3 is a cleanup
patch by Arnaud Pouliquen that factors out rproc_release_resources() on
top of v3 2/3.

---
Changes in v3:
- 1/3 (was v2 3/4): Remove the dev_err() when stop() is missing
  (Mathieu), and rewrite the changelog.
- 2/3 (was v2 4/4): Move the dev_err() out of the checking of the
  remote processor state, correct the comment (Mathieu), add Tested-by
  from Arnaud, and rewrite the changelog.
- 3/3: Add Arnaud's patch to factor out rproc_release_resources(). It
  was tested on an Allwinner T153 (sun8iw22) with an E907 remote core,
  covering normal shutdown/detach and the failure paths of the boot and
  attach recovery.

v2: https://lore.kernel.org/all/20261124071409.972-1-hyz3367@gmail.com
v1: https://lore.kernel.org/all/20260929075453.2324597-1-hyz3367@gmail.com

Arnaud Pouliquen (1):
  remoteproc: core: Factor out rproc_release_resources()

Yonghao Zhang (2):
  remoteproc: core: Guard against a missing stop() in __rproc_attach()
  remoteproc: core: Clean up after a failed recovery

 drivers/remoteproc/remoteproc_core.c | 76 +++++++++++++++-------------
 1 file changed, 42 insertions(+), 34 deletions(-)


base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.34.1

