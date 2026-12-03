Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796271859;
	b=KGdQ0Wb8mrMKmIQzy1eNmCNVJNRgwdy2D7fJt/Z8RTl4Hv79qI3lZS645p8rTluhKFZ0
	 Sg9S4kQAZwLCK+khPCmasFmEoVcQdvqcte+EilVvHKVzPnW59dvGokhVTGRy7hPf522QW
	 x7N+AtCyV5vJtwgvnH5OVmBwGm9AN5YqJz2WSU8y0YpHlpuqQiMmEW4g2Bx36zziONjBP
	 UO6Qa0UanzdYWJLT9KfeSJssITU0yZwKV8Xx78HTQQiNvHq43TmTYZ19stxC6rr/lhPUu
	 AgUapNCouTm16pWu5DgXkA9FO5eSIi31dDC7pucpDA52o8YFUWnTYZ+KBZLlbM5yWlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
	b=iaxE8lySLUfy8KGluJenUpAXKfuq9E5AkOmcqnUrC1dnAavLdufvHYfauI0oWnZo5Qxb
	 00Z2FtM8RVXBNe1a07eSLgWXvyXe4EHoSW98/DLNAwq6ROSvlXPJfmvT9FPQn8cPnmMzX
	 qMCmJ/qFyg0nfp83cgrE8DH31F0tcZhWC4NJ9SnSiRHjB7PfoXgq6f17+nvUuR23vY06d
	 jUr4uKdZtf7EE40lB1lFEhKL2dnK0h9s1rbMGcR0Dua/TT1x7s156w+6hBn0KFK6jg2dC
	 +agYmsN6iHf8W26e1Hoi7jJATDh/IjIKKud4wBoZXQULjkPF+EmKeMLlNIw9HQb+GMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="usK/oKvJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A54606A32C
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 04:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A54606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usK/oKvJ
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92107df3f13so131300626d6.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 20:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271858; cv=none;
        d=google.com; s=arc-20260327;
        b=pWuSDMnFXuzUCYIlsmKGpDj4W7IqSFP1Vfsq+jWd+cDhO54X7e0HYp6/TpXsYmaUeD
         Ob/4mOFo+LJpxB4rGNmgE6+DuNmfBLanF89NyT99yOU92wHMlIUCvLfLtj2McqMgZyx2
         52LxhtHrcVDrF++Go6NY0buqXxBA5VNeRG3RF66urE0ssu8OL2POWoTiHzVgn14qBvGK
         QpHp3XzNmMDXzhWDjLARM4fUqn3fzph3moo6UBdnjZbxZdyHmzo6DU8J1Vunbj2FePyh
         bYq560hF47OpCGp7nCqN03Ym8+jb+okuIaYX1hxUI2y2CmhxKTZi5jtbZXS1QqWgSDcz
         zoiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
        fh=Mu/Mx5zuhVlVOKG80WbwfuhyAcsblJ9uxQ+LFEhJXpQ=;
        b=aCdJsX9rTeG+vu+KahslTE388dbwLcdX7mzyqTmPybgM3vOHgWpAbX/B2W26NSyame
         mAtkUm0UFHFKGkZGAjx6vH0CHkwC2P8l0wFuYhRnoaIsnF/SWV1fGqzcw2j2MZhb6FPw
         QsMpDbNZ3s2bx70hE22Wc8MZvffbZvWzhcdgz/5+g3Vlu4bXJDyN/c8jG7iQum5TZ5ks
         ncMhE6OSeZwHd+04EwyA0ByyN8AnrXe7bCH5Y5wY6IYvRx0d237SjClc30n6p9U8nhLl
         J8ktXvL9nFpytFAR43T+OUqctYcNv8V+Y+8b5N2BYks3CB0wEtgxWys+8kpehH6efsBH
         lvDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271858; x=1796876658; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
        b=usK/oKvJrywdf7A9XpheEz/A+EaFtLeXqYvQ5gvairN9vVtVqNMFvHulJ0axrduD7B
         orm4irERerID/FLNNtMP8XPKgKmQxoouu/vji0eqQPUAPmQljCluDmVkJ3Oco906+jXM
         LjxX9hvbOXHTUByN2HZAYfoZ64pyY0UovtvrT2w/POoDInUpnhvWGl/1SnjH7aWe4n3h
         skxlRZnxLhe3/szBIsD0ttxT677V3zY4Veg8H5vND55p+WcmwXU6+70m3UWrITAUIfOp
         GgobkXSkquU2Y/cEJTQKmiZJZLrxuB/IscuPjKOnDFiQF1YwY2V7tNQepCG3Q8TsQWKR
         H2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271858; x=1796876658;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uiSblthaD9lF+HKVXSFEkCaFSE0+DBNnbYC6X1T6Tyc=;
        b=OpQLvPbxbRCbiHfSQJ7lyMxe0twfvuk0T3myT22bwQeTY966i6W7aXia33aSLWYWYW
         2nliuFdCAwnNXP8V6XGFQplCmeluD9j6+2uRpb4boHApRRWlcZv3ozm5qo24ioC1xeKt
         Dao3jme9e2EFDVTrLmU2DmUpwMW3aJqeqjYQ2oAOyiYa0oYIfhCk4A/dip7NNANwd0Dk
         sk4cPQrGg7wvqyYyPcfTi1B4ZEz5JKm2Rq+jGismHHd08jAGcdON5apbeZYCRtmXHY7b
         c38s4FAnKAkys/zyBQcDGSCSxp5yWV45C//vsUpEjF6eLiCkwZ4ZcZXJg418WOEishjV
         3Fog==
X-Forwarded-Encrypted: i=1; AL+hErEiWgHWkipgG9DOYBqLHiWzKP6sqMsvSsDhbsbmJACeYU80C9gepxE/gY0OmBNZ1NK/cDahdOPhKJqrP9lzBrQc@vger.kernel.org
X-Gm-Message-State: APuU4Z9y7x2WChkYyGH8RTqHsCkw0yy2c8VvVpk5EOnRSTLwPGAPsnin
	/7Drtx81JMT+V8qY6ygMtiviJXYJcc/P2gXUbpBueYSQEvsdXPNdV1FPMfgTw1f2H5AjFGcCBsK
	BrzM8b1wf2/N3uKn3U1VQVjBnWkE6tJG+I98OulY=
X-Gm-Gg: AZFdTZefSSCIxzyojVpVBFy+Q3aIs0VJY8qDbRflosWJnIc96d2g5Y1Mqw0H9P44vMu
	AFnRd38/DrA4JRVUAjBIrhlRp+L5/4fDYHqLt4u8umtDNsMpaA8Xq7cTLshbyJkJVtv9zrFvLmG
	+2Pj31krY1CJ72gUS5relhGEf7T3WvtBJW6/OW+XJOTcugJfLnoI3sVC72TWnxCe7oDPC1y/XRM
	I+n8Q0tv1abXmrOSHEXT2bLThXQCbwYZnXxHRfzX9aMBRQ7AmU9tCJ8PAVUC8MY7LMA0ksMjHb0
	TlJAc68g+d/MjE2JkulSMbXC1CxS18nLl/HsxXCAqtr0vEuu3mzWKljUk/tzNo5C//SEpYxMJkJ
	DcXSY5qsT7o9guqmYSRI1jpI6HWkDjGog3f6+
X-Received: by 2002:a05:6214:4a83:b0:921:1336:7615 with SMTP id
 6a1803df08f44-92134bc6c38mr786575636d6.58.1796271858085; Wed, 02 Dec 2026
 20:24:18 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Thu, 3 Dec 2026 11:24:20 +0700
X-Gm-Features: Aa3M54qE-W1dc9s1AXgljBwp3rmvC-qn3zNokrQxryVJT9NGR-Hu7Ue5G0qSP38
Message-ID: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
Subject: R-Car V4H remoteproc and RPMsg support
To: linux-renesas-soc@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com, geert+renesas@glider.be, 
	linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Wolfram, Geert and all,

I've recently been working on IPC between Linux and Zephyr on the
R-Car V4H Sparrow Hawk board.

So far, I have managed to get RPMsg communication working between the
Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP.
I've also run some stress tests, including virtqueue rollover and
backpressure handling, with good results.

Currently, I use U-Boot to start the R52 firmware and Linux to attach to it.

While looking through the mainline Linux source, I noticed that
rcar_rproc.c currently only supports Gen3, while the MFIS driver
already supports V4H.

I'm interested in extending the existing remoteproc driver to support
V4H, starting with attach-mode support and reusing the MFIS mailbox
driver.

Before going further, I'd like to check if anyone is already working
on this or has plans to support it. Also, do you think extending the
existing rcar_rproc.c would be a reasonable approach?

I'd be happy to work on this and contribute it upstream.

Thanks,

Duc Le
