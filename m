Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796522071;
	b=JMM+axlWaxcXQ1n3VbVYAQxIemN1n0EwWesp38Lc5ifQS1vKQBnB9H/fGmuocKs5sfjG
	 Jam8QVc4Q9OxoM1SS2rihif11Tna8BHnf61uJIm2fHpxT9btV1T+tLniIx/GUmu7NiP1y
	 wdVz7SQHdcWzUUpdYAI4+EHzwejRRR5wWb6X6dUJSAAEpdEqxMogBEs1ucrPJVVF9idPr
	 xrKAitJSSBqrxM2VX8GxsfSthALZqfR7YJkhIntKa8xva/IMkHY8jQt24E0nEcncGYbV4
	 iZw4nMb8aKX+muLlqjX0X6vsz1XHgChYV6Z+WNCV17gyvF7riiF8jvLIW5dMruDJjIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
	b=5MzpGDzvCDJSK0BQe4jCkm/Ht18CUHMobf4qln+9jct/jTRLiohHHgMyGYz66GoM9SyF
	 hZ6QwSiIr+NBD2froL6Ncv/y4eWB7shbwN4XdxbzDHAfBfeZcHo7dvS2LYK5fQIu2Qxy1
	 gxirPBWLT72NWlQaKeygO/PjNgy2sS+8NCKvwhLelBUehotfhFCQMvPsDLgP8qMW8kYr+
	 hMgqopVsX/2j+f2ibdeSZtkgM10H7ZZAZNwnKEjN0HC8VlKVThAF3XnY64PGEP4VBU7ud
	 fa+yVfIlI8l1w41PTT0GHWBr0KzbKQbLTjlF0/fSW+ksbJWhIvDp4dUBjZs09X6FhNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCemYMex;
	arc=fail smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FC3606A321
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 01:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2FC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCemYMex
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213fddb596so29565626d6.2
        for <linux-remoteproc@vger.kernel.org>; Sat, 05 Dec 2026 17:54:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796522070; cv=none;
        d=google.com; s=arc-20260327;
        b=Kr40OqlyNKSiRvVaz7QnBCyyhzfgbt5Wx9OXppo1NRDgw0NMpMTEoDIvqSb+OwGEUB
         IOX9H7QH0Nq0I7KWkEs6vamEgBVYFDgLIJGJVzH7hhLDMT3m5lDMCkDa0LJb7mX8lLaE
         mknyeL069tqmYtU+0BvXu3k7T4O55IzDzRGJtJz++oTmN8YJTc1Rlc2I86R7lbq+97F3
         qQnL3Uv5OQTzr0oXEnuEsZGjtD5X5oFOHLXKKZv5Se2jiVpIzm667MebZjVgJh0ewZfW
         l0moAr2ucMNh2LEnq1CTAzeIMNuq32X865sMJaHGyfLcM2PUVw+M0q27K7Z08qEt0YOG
         /nvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
        fh=jR5X5kqZZTWdL2kIBZsNSYA8FvrVp9pjAnbKIkuHCQc=;
        b=Z+QH03GHOAlSey3GgYj6f4uIWAxLdlrRcRslHIoTU9ot8xfW6Rj7v95UMvViLacNwY
         P/ma+p2It8ktLYx6tJsSpapxJbHYlefnlcsBuS58QCBLo5TAyFTEVs2LomMG/oc4QB4P
         OUUn5hEUgbGMJBzJUEjOWMvSw7t7YS086TdEnqFmgqSmbQb39faH2z4gjlXSEGPIsMfj
         TfrK/lKEVTmeHDHLh6OG++0bOi2xQ5R9zQwu03zzXtwX8AQ7Xd3yGShm2p/lcwwDdNqV
         wTcxNsvCT7rCRdb4bSHh30geUeUb71Qdahe4oqsafMLNbfozktwePGE6t34sa+bL77a4
         MRgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796522070; x=1797126870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
        b=QCemYMexEY6gG4QED+uCFRXXkJL1AYKhB7au40CH4MzEtezBWusEP4NFzmoeSWflLs
         U9Le0ByEwMDo2cASRgMiN+gqzZvG5N5iH8rZpmsvTXg55y7IED56BNd+CqtTVd1ehV9v
         KhjRTbhuJiRZBrWoLcwhQiI0wZtt9FXFaC4ibYr2oGCNEB+GVQpfe1oC5MWX+ezzLkJ5
         9lxCwXYaJdBx7Vhbmb5j+uwVxrhUrT47/sDiy8brP0Mw67Tj2DEnOh9+VwGVrlKbkRWK
         fbuvTjN+IxfrHe/xl/Sd59svQ6bkbLPvCRWT5vtC0gJq8UYfaHjGk91MMCnb4nIFeHQV
         p2rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522070; x=1797126870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o22LnmdhnrqrOlSNOqldEdjnC+cm2a7MiEqW6TGI9Ww=;
        b=icl+aYP7FTyeAXXA5N7rMty0rozanb424eatlisMXer15uukFjZBwnfYH8hHiBNOpI
         jwxQGm5p3F5L4NAJte8punC5SYx/NEIilH9oMtJCf7eW9vMaakOFdH76uMHLAwPE5gup
         JOSpEJxyn/OWYPmUoCsgckwhYUOP8VUleMjXv6/xAsAtthSO87ghbVgdVtvaAXk5fmUT
         BIUZ0egz8a/M7Z4Gmg6oeoBNsIGKy5RmvmRikgRjUODUxb6bKqy5As5qEjylfPRVtICn
         aQdfFkdW1SmLhkc+Tp6FIkQ+xmCoogird4K1p2eep5IoCxPXbfWJ46hQSPH39K8pD8Fc
         3+/Q==
X-Forwarded-Encrypted: i=1; AL+hErHIBYQWMBK9XZK9v2xyHkwzJKU2vVEcp4OboOFepwCiMZDaB2dJkhe0L1uPU1T8TdNSciAsjKR57Cf1Wg6exM4Y@vger.kernel.org
X-Gm-Message-State: AB4q+uEm0oXGQyFoWpTkkmv9fsr3YEfrF9nuAzUphzu7MvK2flm3GkR3
	3vBCIAxjLM0G/k2814xaIcKOjUsa2EFPnbNTEKCN4xI1He3fFjoRVDuMQlNiq93WcLzA6MDCeay
	co5RdaJ19rLbBwNxiaKS0Pp3KHUq2Y4M=
X-Gm-Gg: AZFdTZemB1p6kEpqK7txICW6QZI+YmOeEQ73j4w9CCwpIqrgag7pMzI5mnN7a8smfVA
	oaj4GC3v0YXW7muPdUVsd8/gz5iME/OXyek1a+xNPPiu5vUXiyA4EKgiisa2Wd/P9lGTle1KYsp
	HPQbqopAq3DTykZgnJ4r+mps7Bs0L3jfF7L4EZIssvVVJ2jHAZOcs6Pe4DsdEMfUM9JaG+sb3sm
	8rJl7n+XP+H5x88Zxdt3CzIigyYGF/vmz0zYUFJVA1FhQeZiNce7bZ3mYJcSrjAivhQzNA8HOkz
	8P+4yrhfZrNBt9p6e0wowLFUS7uoH7ksy6XqtuCkwpUkNFBQJth/iX+CbNwxT6aNrWpAVbbQzQe
	QkEcdCE2IGjw4BnAr5BqDX9eufMbTp1WMeZKnG/mrn1pB6jN24T+GcFvQwnVrZwlG1Wj8ow==
X-Received: by 2002:a05:6214:d0c:b0:921:9b01:489e with SMTP id
 6a1803df08f44-921e2676decmr106938496d6.49.1796522069908; Sat, 05 Dec 2026
 17:54:29 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
 <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
In-Reply-To: <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Sun, 6 Dec 2026 08:54:20 +0700
X-Gm-Features: Aa3M54pnVEwwRFBYN6r1ZjLSiOgM8m8PRah0n9P9159i5R7yZt_0zLISQqBPAtw
Message-ID: <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for the clarification. That matches the approach I have been
using on Sparrow Hawk, where the R52 firmware is started from U-Boot
and Linux attaches to it.

Thanks also to Mathieu and Wolfram for the feedback.

Before proceeding further, I'd like to check whether there is any
ongoing or planned work on Linux remoteproc support for V4H,
particularly on the attach side.

So far, I have successfully validated attach-mode operation with RPMsg
communication on Sparrow Hawk.

I have also experimented with a cooperative parking mechanism that
allows Linux to replace and restart the R52 firmware without stopping
the core at the hardware level. This approach has also been
successfully tested on the board.

Thanks,
Duc Le

On Sun, Dec 6, 2026 at 4:51=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.org=
> wrote:
>
> On 12/3/26 5:13 PM, Wolfram Sang wrote:
> >
> >>> I've recently been working on IPC between Linux and Zephyr on the
> >>> R-Car V4H Sparrow Hawk board.
> >>>
> >>> So far, I have managed to get RPMsg communication working between the
> >>> Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP=
.
> >>> I've also run some stress tests, including virtqueue rollover and
> >>> backpressure handling, with good results.
> >>>
> >>> Currently, I use U-Boot to start the R52 firmware and Linux to attach=
 to it.
> >>>
> >>> While looking through the mainline Linux source, I noticed that
> >>> rcar_rproc.c currently only supports Gen3, while the MFIS driver
> >>> already supports V4H.
> >>>
> >>> I'm interested in extending the existing remoteproc driver to support
> >>> V4H, starting with attach-mode support and reusing the MFIS mailbox
> >>> driver.
> >>>
> >>> Before going further, I'd like to check if anyone is already working
> >>> on this or has plans to support it. Also, do you think extending the
> >>> existing rcar_rproc.c would be a reasonable approach?
> >>>
> >>
> >> Extending is always better than re-inventing.  We can revisit that
> >> approach in time if need be.
> >
> > I asked Marek the same question at ELCE in Prague and IIRC his answer
> > was that enabling cores on V4H needs to go via firmware from Linux.
> >
> > Marek, do I remember this correctly?
>
> CA cores go through PSCI. CR cores could be started in U-Boot via the
> rproc command and placed into some waiting loop, until Linux attaches to
> them, since the CR cores cannot be stopped once started. CR cores
> currently cannot be started via PSCI as far as I can tell.
>
> --
> Best regards,
> Marek Vasut
