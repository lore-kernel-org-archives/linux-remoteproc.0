Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848975;
	b=ZxrgbaaFukYxBQKC160mc8BnVGn4BXqqXmGtCKEGMyDwLf9CCG4oOMcKXbP9oouuj2vm
	 nOKNIAJynnSeTah8gC32CzsnzOa2F/oaFchsyEk7Yg4yy1yHbmTbJDx9TkCh9WnBUBBhl
	 iVvQkKuEQcEyoz6raJj6gIyspVIzEo3/5kkXsN3q6w1X9fsaf8MZP6KRcFxBmrpE8PCmN
	 Fm/PxHxjq3sLZ4e5yib0fJi2QMTONlwAN1I6vvYL3EI6+Q8m3/jutBAs+zClPCN76WP5W
	 J1C9jt6bWB0XBPBxuPCiKeLNEuH4mKWn8cEl+aVlSjouSZvIEL0dxIFrEwuvj1/NhTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
	b=THPAZ4oj/sJJgLlNmYKTCcpno+D4mnrqkwF4BnqJcJA9r6cAxriw2ZBV+/tUbv2t8qi3
	 +l6oI1VgAGV6Ku7VoIEP1p8Qp2D+919++bCrTx4A9CcSW54XQvzcoNgwqU7CgRP2/VsTN
	 6SjavuBL8Ii1gmXQ2V8jSCEOXl3+n0GyPnuib8pSDks7wo9s56LmgHonfj42hdriwEcFH
	 p1ZoHnxDFqfYIKIktZVE+A5C1zyHWHyC5G36hSchfjwUS6574F7dsw0x7YE1kNxvUn7sA
	 4K+Xt9jOAK5WICvggQDJznuWiRWQlSNKjmnezJ6YAQfieju27SgRaYd10FgL/LLT2Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9ttLFmL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87830606A325
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 20:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87830606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9ttLFmL
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c524ceb14ddso16226566b.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 12:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848974; cv=none;
        d=google.com; s=arc-20260327;
        b=VT+pI8aJ0KDLKJkpvnD1bJMZLHbzGqynNvWmTzU2A7Hn99BAOWGRqSHwhcojM6YYpa
         KP3byGAdPIgc0PDnSb2umxS0AjrMNEZtSv4bDrjXdm5J+cDmiBvUOb9Te3cSMVGXNMSB
         KTSoAksj0rin79ZLhwIKO2Sc+WMbv52aFB56wmwmA1ompSG8nL6BoPwTJAtZkyk41xZj
         Wtp//LIVwmqJBT3ZcGECAfTmtMBYAVW0hJJCfy1uO8QW+gZ6CmgpGCCqZ6xXuOwQ65Lm
         hpXLwY59crQ3d2tZhwOB8jzfu+83bCUh6RyTRJEf5WvGPfbhp9fsVTu7LVjabh7jcGyl
         RbQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        fh=OAEd/Zl8XQijFFiBiTFzXgkXL6IIy9KHPJ8Luim+oD8=;
        b=OJcF3zQNHl/UOICiZ+3xE+p3UJwciQbNKT6no3BcXRygyShRXFHVlXQcC1jL50kSIq
         Z6lj8Lghlo/0b7hjuvcZCXJY72J+a/DQnbXwtgvsVekNi4eV35KwVP1cZDN6yWBG6RS6
         7BtnIXT64Jk6u+AfFmHH2tn+QbGg8YKIbP8TshHb2yj4xnt45T0blCPtx6nE64EaxOeN
         XS2W3lWZ/cCyi4iK81GiBHYbkIpgpv7viXpnSHaEO0AGNinkayVjDTrT6CAme7wqXPMA
         sOeEkbfkFFQCKUu7dbss+iqYJmlysnk2lm9rcjCzV4pHlRMxqh/Vuy5zcWpoPUjHpZTs
         ytrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848974; x=1797453774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        b=R9ttLFmLoai7wBeJtdm5ej25On6i4HkgG5mJYU5cr7ItfxVkM7EKV2xKIhG/JTa3gJ
         TE01eNnWI1Z78nqmzOBoG97RhPwIYt46anQF0J0S++QkFj091ZeVWewpHzeWA2t2zQss
         Cb/NEeKGathbyMvAs/8Y6BTgmrXj5vFvmkzhPYcRC9QI/gyKgDxvMcI8ckWqvZi5vJQv
         9yxKnP7ssj6gbfZO3RpCy/95tN6SSTHkZsl3HwL5oK/wNQ48ZkhmhTaSHeCFCUmpBGo/
         /Njhz4hn3DYsvxkf36LqfTe066NJNuFDuY2ElK1a5/BviMCKNuaaxWvrNqbDrOODPX8y
         OyVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848974; x=1797453774;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        b=Nbr6de/j/RIT4jm9e0f0rnt8kXxNjuzYyG4bqKeKjeWNzsuuPiS1QIRvTEZqdLIzev
         OaGeMzcL1ZYqEiI9m8ooQi+V5scKmQOlMMAEqJhkJ8MKOGPtqZxFpzX9KZ8eYbncRFsr
         i68PhmOYoKwAok6arNwgznYsrqKBMw2qcchs55kEEccuq9vrQ8UXZ/15ENlIEg9HxKlf
         YKqBMiZ0Vwx17+Cu4qhWHdhCE91ahOmjvPWuUA96b1/xDrqgM+B4cV+qs97u7847OeBR
         rNHSzu1l/eIa5Bshce5Pz+qvIafJPlEYZPRRdDchcOtlKLP8exTPRE/ZqyGgWAtauJSM
         LgkQ==
X-Forwarded-Encrypted: i=1; AL+hErGfXKy0802FSwMr1VWvDKtl4BL8aCD2iuUhRFUGzYA7Zu+fIXH3kk8JLyHOTMRtwrfsmWV/hVo2gOzbNoLdn8MS@vger.kernel.org
X-Gm-Message-State: APuU4Z8qC9u7eeL7OJmxswETtaKAVWsHnHuKYV6Yp5w9G8Wy1aZeK2yJ
	Jd6DKZdcQw+EqKF3qw5EE8eVzp1I+Gm47mHPepuqcGRsW0loCJ6YdaY109kjB6YpOFy37wJgiyO
	BnK3SU4glrQUqLb3Tzk+7M01I8g/6+Mc=
X-Gm-Gg: AZFdTZe/gBbp8YYIfkSbmLrRG2M2X+2swvFolF8spzQFddJ6qBZsoqcwRSvGaC85Xy7
	ZeKvq3nlP6NaGM3Dp8K0BcMafQ5sa8upntQKuob4XiHWDHD218HJOrXilO6/gvo8CMTbEvzo8wt
	3NK2vh5OtddpDjof8iKUqTo/DIL0Cwqw0+NDZNLJZywt05769WP2VfHdYDGUdQ4y0ARKyhkZZ9F
	6YvPf+wRSydgrcfHq1V7mGIWdftiRq7/uv8rogCc6B3jUyAedB1AcBZLD81N3Soc8HDprsR1gXB
	2LeREzf7+J2Uhj86j0BOO6higdO9g69a85r2SXGQ1fbC0x6NoT1TOIk9Wt+Rb/dYkbzL1jLxrY8
	RPzGgGygJd3iTgZDyEWDCn9somxgccX/BstxdgPsSrxWgYjlS7dhFid4uk6nwWtybQluOZ+E=
X-Received: by 2002:a17:906:f856:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c5596c632f4mr269800866b.1.1796848973604; Wed, 09 Dec 2026
 12:42:53 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com> <179449169755.340135.1858110679427620923.robh@kernel.org>
In-Reply-To: <179449169755.340135.1858110679427620923.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:12:42 +0530
X-Gm-Features: Aa3M54qSNNyi0UoYAX8-3GMCctADttQ-Awwxul1LC8GPrsYQpSuelXcKyz7I-PM
Message-ID: <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert to
 DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: devicetree@vger.kernel.org, m-chawdhry@ti.com, 
	linux-remoteproc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com, goledhruva@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 7:25=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > Convert TI Keystone DSP remoteproc binding from legacy text format to D=
T
> > schema. No functional changes are introduced during conversion.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> > Changes in v2:
> > - Removed unnecessary refferences.
> > - Rebased to latest mainline.
> > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1=
-41f7f078b44e@gmail.com
> > ---
> >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 -------------=
--------
> >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 +++++++++++++=
+
> >  2 files changed, 126 insertions(+), 182 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
Hi,
Gentle ping on this patch, Rob has already reviewed the patch. I just wante=
d to
check if this is good to merge.

thanks,
bhargav
