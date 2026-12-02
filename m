Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221836;
	b=3jt5Mjec07BI5W3iLLMaPENLOrdu4m4yipfz9+4bnpQp0DbxMclQ9YgNE0kmAUZD/KMh
	 hYkbvcslDDNtBbP0BMSpPMKH6RGx8agATlGV+eNVS8kmE72TqWF7ZhrZTQ0xY53p7Uf3W
	 Eyby8P1xKsGfQqGuVcaJRN4Dvvak1ltnxkJvazrSdNQg88AcR/BfCWDZzvB5s3pyB/WxP
	 /AWOQjVvEYU66Wm34Ext9SjR6vQ1nKVTiU6uZyxIrzlxXUfrd8naaJ1mJ9ZTs6MoKYjjy
	 83BsYLghSPciB02cbfGm/J0sl3h+aJ7FfG4X5m16p2V6OjJ9KGUMv57pkx1tCwpvv/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
	b=QPZUVR+rpclPpakf89sVJYN/9cWY6UGAHGb6ShsGD3Zg55fdSxHTQK33rKORGLXr6aGg
	 Y8tgSktoXdilFbqNh6JzvNyszAWTdmnE275tZfALoUiheQoAfmEELI5NXlJ6fJOFP+b73
	 Labriysyb+wLq7wB/LaYq/UmM+LOoZlZ9hoXoz1oOurzPQcGSfGAr2nGKbu56+cDWxhAN
	 EdeetV9V4A8+IG21OnJE3lEvnpzVauORuwnC559OUVbuNK/BjWYD1vR9XbP8yWf/m5rlq
	 nbdlGAv79iFxEbXo5Yy7e8Z4MhutDLBv8D7t1MlgfBkEp5A0LZ9E1LXxiMlbnjHMIMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CEB606A32F
	for <linux-remoteproc@vger.kernel.org>; Wed,  2 Dec 2026 14:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CEB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4fb5d96b3so202336577b3.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
        d=google.com; s=arc-20260327;
        b=gEQFH620dg5xgTwIVvR2Nsvu0SKaHXaGVIIUgZYCsn9AehIGzN9W8UTwAhLtjtmcIa
         5UHJO54PV5PHfmtVSL6LgfnTUxsK+NsbFiQlCI/ONsgqK/1/Inkvr9+j6CLB3hQEqrhp
         Va27McAsGk0wbVTN6562sQBPeC+8MGYAsXjj9Pc35JlDNAq2FN5lmFiF9M3aoplTiLU8
         PAv5K2SzS3MjbbkBhbWCvimBEQEIWesGQuUUCC9tFNFG3Cag5+NPpPqlUfhuoeDcyL9T
         zf3hBByVnNo/SN5W4B3+JL5lH2Q0rSd1mXIBNfH0qFq7H0mtiAEtyZtVWdF7FuEcUyxQ
         VFuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        fh=aH42DLDbA17uxMLpDUgcnPgQ7GVL+LnVCqFUHSj/aVU=;
        b=SvBgiV9yY4fZeiQLk45xB//2ytHCpMURGMC9FRtSqg9coAAYHmcOCZyc8J5MqN52wI
         sSct7gCfjEXan5Spalf08QiZMut7yS111vSyZ29ENHpneMCYvJZdw0pIRR4PXgPJMbds
         mVDuifgPFSQg8olMk8w6pMg6NCZZwFsO57vU3BFLDDznRRYWMaBUJW+s2uVDVO1Ttznh
         O5Kd0CpsRTzw/l3prvEuiGx+b/uaARPRBqkmhkSPMBv1nv3cvKvBO0bo0ShjhCKVac9P
         nYuWWBs7g6JmQCv7EELb9UG+bAUQYRIUhdkM+hxwFzwT0B9JFwJ/DsKcboiGJshikhvc
         kMbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=J1fpv+Dnf8p63lqAgQIQz+xk7QaQm24ikQ9laP39tFOMy7wvsx2X1rj72HO7KLbhfA
         HMTNXPq2Dsl8Gva7Aqr42r+X+gl894J2H6ZZA/PjQImyAlxW3H9a5ZIoOYlmUQnVN5GI
         xOjpmbF+DY7+sM94sjpfeoSmnm7p3voAv/9iyYY9bUB9RkLhpHvVQzRtToObx5N+HrDA
         nCxDjSYx9TgeHFlYjOt1jppI1ksAomJng/bylSWs9Uvng4WR++SkH/S5ii4qhmCFRHP5
         aRqDz2X0scmi7bOBlpBRHqxCp5s9PuW0tbY6k10XH6bTBH4DXkeebieK5HkNbRriEvYG
         cVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221835; x=1796826635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=PXKrMwtD+mSyj5tWJEjXYOti4wV2gfO3Q/DG77Jb+1togjXAeTrKgL3ODDkSZkZXKk
         xVdPpqTsmxQmhvXB5Vfcde2I5qHalZ7J0rYjhQawBYBmhF5g68FmcA+byHoSXorqX1rW
         Y9u4eW+xjnVo3MnbUWuNljfiBI8frcXx0TpZbEjBYrm9N5QpE7IURuE/9YV79dCy5rCH
         +iJkDEAxkL1txxd8027Xx2Shhweg2emHIWwFA/DMQzMi51C7UZWXv0d/9o1CLIPJ2Vjb
         Np65JDNDbwvSfJ1iVhnU7dd7zX+yP2z1s61JPVKpcmVdP4DE2LLLGXNuNt8Qo5Ogk/NO
         vU6Q==
X-Forwarded-Encrypted: i=1; AL+hErHqez+STi715zCF/ayZe+St0ZnJeU5FjRMUwbQ3F6PbOQBUz4iA9GA1NS/eKn1qJ7G+pcKdtjdzPA6ZKnKcb3Mj@vger.kernel.org
X-Gm-Message-State: APuU4Z9IOPNCGT/0A43Zc6yJibNRlAv+mLl4pClTlbvsqB3+6VaCRoR1
	8bhgOL65cOSZ8TZVD0vP5S6GI/DgzmioChqVm1EWgeWdPi6wIDyJ30Im8EG0A6s380wCHcxMVej
	65Bsj0EH0vZpBm2/fZXIiGwO7wqlPnsc=
X-Gm-Gg: AZFdTZdCPIX6+tYyJ23sEQU9XIGu5XAC6DLl+NH1XswlKcAsHAaaj03yHpOlFy2B+HQ
	tMcC72MqUUimUlzg4W27AR4QFha2ErfbojPNVQ9z4q+SooXzUnhcRXK3x2cntkLNHDX+rKIOT1/
	qfWtNg4z448Q4vgI4mFJbsEoWtlKnWblYotH/hfAZaMPP4ezhihj8Kv73HM3IE8cC3SE2MB9xwl
	BQrol8WCZ54QhjwLCr4dOjgh9lEx9SX1InOW/vgcaHBNsx9mGAGwdfN9Y+7SEMFZB7rmHXJFHfF
	yuJy86i+mFHMgHAFJdZjzZp/+mholrgPT7Fh+Z1u404Faut8JQlzfSeLSk0u5d2tk8AR4g0hAJv
	yOymnDhHGC0zIk65Jd70qknpcioowEpbB3rXNz0U=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net> <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, Randolph Sapp <rs@ti.com>, 
	Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung
