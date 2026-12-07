Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655533;
	b=rdU7HBoKz8+B3LwTctADUV4dRQx4Uy1rd/J3ikILlxpdYPiJSwgAAQZXQPsjua5bILEL
	 akgwkcGBcvsMg/sZLw8MXdHh8Fc+YffP/c6jNwz/7w0rKXXHXOr0bgZMpi8F86TlBTetF
	 TLp3Bt18f+n0Lv/9AZMtc3ryjJYXVGbkTJ4Iu8qSw+k3NFmd2cy9fubskfXT6TRapq7i+
	 ljPoTqP1QY6/zVTF00uCJPNU8E/vLv3Ha82yDkmUFbZ2IBQwkAynrjBRXKG8zlH7U96/c
	 GfDk8Tw2gttVH6Re+zyT7gm9j+g4JQe0/vo4oJTIyQ0ngQOjQXO8SmXgv9FHeAuw6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RtLoNHgVpvX57J92bMOyhXvf/Spr0dzmiYI4ShWM+fA=;
	b=5sdZ5R2HpFMlc9ycLwkuGbKJhjYHQcZZQnjsg/HXR9KHAnXLuiAi/ffbYj2fTmrJ6wMk
	 8A7chLDBx3kUnt0NheScugwmYkdmG6wrmEDT0ZqUuhceG3e7JdPUhaouivAhPxoGE+O99
	 J61K3B9nM604xX9/jCRt4owZV4QQE2sNra/3kHTjs+Qw2fUlwTfBZ8Oy0f3jJkKUdmSJo
	 itFLIYJ/rriUWyFZNzZm9gsqN7IorWZlO+s8vuCnV+nzAlOAEZO8M1oI6b4dwImnwhgl2
	 0falJ6kq1j4Z0nf3d4vLUuqab7m9B83jWY1hRFf0eSof014PEcwq5A2XRvgyktCVlxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=er+pQrkk;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45540606A69B
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 14:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45540606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=er+pQrkk
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f041f88577so19955565ad.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796655528; x=1797260328; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RtLoNHgVpvX57J92bMOyhXvf/Spr0dzmiYI4ShWM+fA=;
        b=er+pQrkkmnEAyqWGsjw+fpw0bM+VW0UY8oySw0wOqQVHbECNQDeNMgZZAm8hNe1V/Z
         HmwyotH6UzDHFjvxXDd5oLpXPR/+S+WYG74eoxb+uDQf0kL6EypTvv+OKAza1+vDo7Kg
         jZikT5jzIcQsxvTsJFo1LWtqBiHdmDmgXuQzU1eZRfRUttdGZSs5me0Af6H4WYssms9x
         RVyWAC+LT1zULAFpAN+WADayTNrNg4PaaClyM1ehhZHO9QOH775258Lr3LFE/ZsEVSI6
         fLLH8LPZblxC6IDzX2RQQHIAA9SgGFHoFLL4KqFt8WCtcV4Kfn3uOPP9/3zCgwN97pUD
         /QEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655528; x=1797260328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RtLoNHgVpvX57J92bMOyhXvf/Spr0dzmiYI4ShWM+fA=;
        b=mE3L7UVBYASOe/NrOpXJ7OyawNkYLbLaFih/O3GoJPq2jfg+4FXJl2wYOxvXDFtisx
         pNgTeNNpO3eD63LKb8HnHKe4avXvZK782+nYY2SCbx9uSaIQojzBYrmjxyY5Ris2awad
         RSCId82sMo0dUZDh3EcolbPB+ss8EuI8U6RL2/R9gRk7qlCynATYXDFOK+wCe+QxogAb
         VzTnzpPbPTkooat/vg5julz4KV8BDIvTHIKDrf9gBL4bjAln0KK0cJcgPY9KFeQC0oCy
         tprbQHpOgpfWuz2HlIwHSm77laGXnpwOqjp6qEUDrOLvaXgG3ez8XGLMEhVkG3Qo9seF
         v0aQ==
X-Forwarded-Encrypted: i=1; AL+hErHzyJMYobVmA0jkRCoZzMKsHp9PuNgevsZjJhXlfvNCjmdXg1QTwl8bsq1m66Hd/zqB7ZIKdVpeFnhZkip0KAXF@vger.kernel.org
X-Gm-Message-State: AB4q+uEOLYvNVgWLGx3VnLIo72F8vGk4SVEAiwe/chwrmRI2hECccxoT
	6tKdmJ3j7lIt5+m3y2BiOGczpITWl2Xc7V0eOjTkiJjMC2PKc6cJXb69iCPTsuwg3nw=
X-Gm-Gg: AZFdTZdsojY5fP0JJ2pZZdioFCTyUDVe0KLOKtSa11UcffoZOFAbJx7v3lr2cYdSZbe
	OzKzVNjdk9g+HJM/7sZkX0AJdEs2+zM326XiKDLpzziEKk2iBySZ35hmLZ8yopG4CfHJJ0W5GKe
	7GDmHGSWgtCkr7lb4H5+ucLxTVBEz+acWrKjlW+ujJcmXVrYs+95AfYeaA0OXYZEQYlBeA7Gzqc
	7SYTfKD1G88vT9S9d596MvDhGGgjov0Icat1VEsvc0pz8MjpSn7nInTfrW+m+ImVenQEzVb+HYj
	0aUKcjZRgEbqTY6p71dLEnn0o3N3fQniLqXr6qNPkkx5D9iavPw8ijDE0/7TbQuMLzUuUL+udwd
	6jxdG+a2JZLApiglMIed0o0VJQDnk8TCkXG7ilNHTAs/WrGnz3RBsOXuSuee3mkEBOEtwmOcWgf
	YrHNf4MvaHM1dQAhlHGbwoGK91AAKSg1/HyorGha2brO3VKgWpkDV7L+R65rd9hOXVSD8wVCj0Q
	8AZAY18rqhqXv3fovTYFHaJpbCSvrzE1Ps2Np92bNoNQQVfXXSVSeTUcegyQDcBBUlg15hldLi3
	TWrS+fwzve2Il7D4dGYY9aVRlNTIb18=
X-Received: by 2002:a17:902:e5c2:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f1b9ec75afmr110885085ad.2.1796655528305;
        Mon, 07 Dec 2026 06:58:48 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:b830:fd4c:1e50:d4f7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941c5dsm51717895ad.54.2026.12.07.06.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:58:47 -0800 (PST)
Date: Mon, 7 Dec 2026 08:58:45 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Chrispine Tinega <dev@chrispinetinega.com>, b-padhi@ti.com, afd@ti.com
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Francesco Valla <francesco@valla.it>
Subject: Re: [PATCH v3 0/2] remoteproc: k3: Recover a crashed remote core
Message-ID: <axbJpfTXcNcAUSIE@p14s>
References: <20261122221755.88160-1-dev@chrispinetinega.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122221755.88160-1-dev@chrispinetinega.com>

Heads-up to the TI brigade, I will merge this set later this week.

On Mon, Nov 23, 2026 at 01:17:52AM +0300, Chrispine Tinega wrote:
> A K3 remote core can tell Linux it has crashed by sending RP_MBOX_CRASH,
> but the K3 drivers only log it. Nothing reaches the remoteproc core, so
> the crash is not counted and recovery never runs. The core stays halted
> until the next boot, with its rpmsg channels dead.
> 
> Patch 1 reports the crash with rproc_report_crash() when the core is
> RPROC_RUNNING, and keeps logging it otherwise. This applies to every K3
> remote that uses the common mailbox callback, while leaving IPC-only
> cores and the probe window untouched.
> 
> Patch 2 enables recovery on the M4F when Linux booted it. Its stop is a
> plain reset, so recovery does not need the crashed core to answer. In
> IPC-only mode recovery stays disabled, because it would boot the
> firmware Linux has, which need not be the one started before Linux.
> The R5F and DSP drivers keep recovery disabled. A crashed core there
> moves to RPROC_CRASHED, and can be stopped and started again through
> sysfs. On the R5F, recovery itself would not restart the core yet: the
> reset it needs is applied in unprepare(), which recovery does not call.
> 
> Tested on an AM625 board (BLIIoT BL350) running TI's 6.12 kernel with
> the equivalent change. The M4F runs Zephyr, whose fatal-error handler
> sends RP_MBOX_CRASH. After a forced fault, recovery reset and rebooted
> the M4F in 71 ms, and Linux kept running. Mainline's M4F stop is the
> same plain reset that this test used for a crashed core. The Zephyr
> side is https://github.com/zephyrproject-rtos/zephyr/pull/125770.
> 
> Changes in v3:
> - Patch 1: report the crash only when rproc->state == RPROC_RUNNING, and
>   keep logging it otherwise, so IPC-only cores can still detach cleanly
>   and a crash queued during probe cannot outlive a failed probe.
>   (Sashiko review, pointed out by Francesco)
> - Patch 2: unchanged.
> - Rebased onto rproc-next.
> 
> Changes in v2:
> - Patch 1: drop the duplicate crash print, and note the R5F limit in
>   the commit message. (Francesco)
> - Patch 2: keep recovery disabled in IPC-only mode. (Francesco)
> - Rebased onto rproc-next.
> 
> v2: https://lore.kernel.org/all/20261116184146.1897281-1-dev@chrispinetinega.com/
> v1: https://lore.kernel.org/all/20261109054830.42715-1-dev@chrispinetinega.com/
> 
> Chrispine Tinega (2):
>   remoteproc: k3: Report a remote crash to the remoteproc core
>   remoteproc: k3-m4: Enable crash recovery for a core Linux booted
> 
>  drivers/remoteproc/ti_k3_common.c        | 12 +++++++++---
>  drivers/remoteproc/ti_k3_m4_remoteproc.c |  6 +++++-
>  2 files changed, 14 insertions(+), 4 deletions(-)
> 
> 
> base-commit: f39ba58941efa63e6c7d10d53d183d6077524bdb
> -- 
> 2.53.0
> 
