Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153204;
	b=UndgFR0tEf3YtZleN7o8symH0T3F1ofmbtnQTbhl5jVKgD4koj3BogGceoVoZVLGpyos
	 ArMysoXNJAp8yJjMpZvRMlM7Y/JJTeJ1RngobFyYNu+CQldHTotTn9CLbZt5AetSrVjVH
	 CyxuvX5/I9h6NRjy5W8f90X6X1cQVw55JqWB7ju20fsACGC6DKpFlMxXTG4MAxDIHd7PG
	 6tcXecKuDM0WGMXAqD8csBSO6YNBjkyd4SPF/LTn8gIFnOAbmhbhI9AxZPL/bu5lfHJ/N
	 OVImIx3ICreR3xJT9J5gNxJOEI6/1ao+vOmktp9qnhAcTN4t1ZQZqXFS2zSgykE5TlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
	b=XyJC7qT4rlOCFPem2U64C2IbgxkMeu0J40oGXfibY47X5CxJKZO0EXERl7LvAYqecou6
	 yLWE2Ai2U/odkFZ1zpFOlGyIBABx21CgQ/Y758Mtm024cPAupelvjEy03ghOhIYYBn/1F
	 /wu4nmTlZkDobeH+Uahz6NP6jppeIkci98U/SiQZaXYB537Kx7N4Hu1RNSRX0m4OI+xd7
	 7k6954oyvsJ/MEJ6UOkIz1XbMS7+KZY94fZHR6TKW3LX65ss5ydq72t94K7lfMNS+CeaT
	 0k1EiuZ5FIBRQpKg2s9ra+U00MWFILNjvqc6ionEYYGmI46wO69XaUbhLfSlS4YJ+kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/8pRoMu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EF8606A338
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 23:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EF8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/8pRoMu
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681edb86d64so2376385d50.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 15:00:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798153203; cv=none;
        d=google.com; s=arc-20260327;
        b=qi9l3r7LCWiTP3bQ4JSW7fEPQ+070wCylgpS9qT27002q9eLqah6h9dyuMWdk0vgaH
         R9WoStRs1AKmTSg9fZGK6nUixU2q6wp2tqXtWYbmgnPV8X9KQt6QoVt+u0KrMjR3xx8C
         kROZJSOJcehPOsZvA8BR8AG/5t/3bgCBfVSTevJlcG1WyjGLMWui8JHHHntOyY4mx7Qe
         DS0BVzhaNypglLV2zN/+fuynE7NJ/CbVka/IeWZIGa9mFSsUUUu2odMPekCI7rfWdRX5
         1rlohJwYCEkWCKZoPdox4iJijA/uPLjxUSEk9dZN8ifLOJmn0sEeZMnmvqDQ0+BNVYdO
         88tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        fh=ZgtOXM9QqfGCeQh3etrlfxLtyKZU7V1NQfbzVwwQrJw=;
        b=LMl3FOKjNImLHr1vW5hcsYvJapNnV/qbZKFDDHYcxJmYdGGC6czVnSF9jI6/TaiZbV
         q4db4h9Y3ZtO+2pM4XmCyWTgZit3UfUTkDZ0UObYVW69d2v4VhdXJkLcQED5MDURmeUj
         OcMWZyjzx6k+KPcN3IzlaPfISbv/iYvmOezR5e08ND9r/cFFDNvtp59W8ywRaEnN6kH8
         2BvphpXYZwKr7r9iMyWA8L4ppuXGYkgujxEnYNyW5GY9EYj/P1jCd6i2jE241hEsbl4W
         8KXJEIds8r404ccWQptXgxOZNsnfjfwjGvd3gyT2tZrcBVSQ2GbeATczzv5y3CaVxkGL
         rYRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153203; x=1798758003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        b=D/8pRoMuMkvYluSsVBDSW9lKyjHSIUQvvpNJWSpBlFdVAU9gw4W3sFSkmiAYW4i8xg
         h4G8MZNFpvkMpYWmEOLD4ezM7Jpq3hCr3D09pQeec9puFeipAfIVNG1/NSFostBZYBz0
         +0QRENlqHRzIXGZGJbbQM0g7UVxltyi9LmaQKHU07Entz4EYnO8vhY1vTef8CJf8MRXQ
         bRMKVaRthVan5VL6WqwgWtzq9/GUinYfc8g+CaoyPx8rMoo7LNiQiksLwv+YX5OCSg+j
         YSgdzLxHc4K79cplphcKANcdaqbFvw0HDN6eXkMCfJL17NBI+fE2bTmPlQrC5AGbq5Ks
         w93g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153203; x=1798758003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        b=fgFC5A/Ojp0lCHOikFnNY971SEPFsm5J6sV6evsiBH8QjR9teiLEgrYPUO8bbYhSzb
         QyeQEh93GgKVzK32bQrFk7/ciIVgim+tia826OCfU9lcHtJUkp0E2EsEAGs2REJEj9D1
         5pzprSwJ2DfcfWWn89eq2jwANv/C2D01zls29o8HAhW1I4n95sl3+U+kAtjX5ugX3OCf
         8MHq4gGs7fWC/tS/2QdNNxik7gAivN580yyWNmCzhVtgyxQ7pyMKdRQreN6L9jk8EfJ9
         vafErI/7angwyC3LIiEHI6fjScGMiyZNP3alfQU06tjOziC0J+9FL4N+HmRWiFkwkwnI
         K0JA==
X-Forwarded-Encrypted: i=1; AL+hErGsFu2lEhxFj3pkIAEWA9god1z8yMjBnMWJ+pyukWPs9gIoNBWNlu8dHs6PHjYQybRZeISgh+U1IRzAvG7UvjO+@vger.kernel.org
X-Gm-Message-State: AB4q+uHzefcJP8wA9OQUe3aLXq8tMer1Ije05/IL60F5zl7FEKZMfCen
	SoPd0eExIkUFi2lUVDaHCU5Id+gBu6069tg57USxiQwPFdzbuNRtnby/xNE+9kN/+x6wdktT3iR
	GsXvhdtdcMFphwLFNqZ79FRZrH+iCcOhEjxsXBYn4KQ==
X-Gm-Gg: AZFdTZdJR7RlIoE2JdCXDpN96dmZh9Jm0gWbQR4YGuhFH+lndoW5wX7LQDzlsLmTpJ8
	zHT/gUbuZz8Frcphz73tevesID62MDRSrRbsV/9/Dy+7GMkmWTbX/CWBw0SM+f+9RdRE1fmVEUz
	6qJvivtafAwOck+Ys3DUr6+zLqM0EM3J8Yzok1ipc0k5Rid5LpgtbsOGgfrV9ZEsm0oqHDBue7x
	yqNkVxXL2450x756WJCKp1Xk5jEcpG8JNyVMuLfqAn1AKlwEzL6jyzeip4qB+78qZlmdZnb9EVL
	wNlHYDt2sl+0Ohx1puqJbzp7HmSoO+C8NzMS8itARSHgHvq/jM6bwWPpkDmU/BhH0QuLfLLp/Jw
	crjMpRE0LgKcWi7AQ8k6C12+OJoCa9onziMT6CoMhMCrw8Eflqw4dohBmeJZ2awtqhslVqK0LA3
	Oy0ZfvyR9gOvhrsoaiwAcUTcKbQI1sfwklN/In/kscg4qeOQ==
X-Received: by 2002:a05:690e:a44:b0:682:2886:517f with SMTP id
 956f58d0204a3-682288654bfmr2131587d50.55.1798153202924; Thu, 24 Dec 2026
 15:00:02 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
 <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com> <sashiko-outbox-287678@kernel.org>
In-Reply-To: <sashiko-outbox-287678@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 14:59:51 -0800
X-Gm-Features: Aa3M54oDIgOXla-Y5zaH8B1O529xuOViq4E1WXpuwy34hCR47bftLbKdAuOb0-Q
Message-ID: <CAPaKu7QHZyWGx90iZUzXMwbLnvW5Fy2-Hfg_HLAHHAj4y9zKAA@mail.gmail.com>
Subject: Re: [PATCH 1/3] firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] firmware: qcom: scm: new PAS availability helper bypasses
>   qcom_pas
> --
>
> commit 9e3cce611c3e9dfd81c706375133adbf2ecd8538
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
>
> This commit exports qcom_scm_is_pas_get_rsc_table_available() to query
> whether the QCOM_SCM_PIL_PAS_GET_RSCTABLE SCM call is available.
>
> > diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/q=
com_scm.c
> > index ee2d801892b0c..1da2bc5544243 100644
> > --- a/drivers/firmware/qcom/qcom_scm.c
> > +++ b/drivers/firmware/qcom/qcom_scm.c
> > @@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
> >       return true;
> >  }
> >
> > +/**
> > + * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource t=
able
> > + *                                          retrieval is available via=
 SCM
> > + *
> > + * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwi=
se false.
> > + */
> > +bool qcom_scm_is_pas_get_rsc_table_available(void)
> > +{
> > +     return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
> > +                                         QCOM_SCM_PIL_PAS_GET_RSCTABLE=
);
> > +}
> > +EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
>
> [Severity: Low]
> Should this availability check be exposed through the generic qcom_pas
> layer instead of exporting qcom_scm_is_pas_get_rsc_table_available()
> directly from qcom_scm?
I can add qcom_pas_is_get_rsc_table_available in v2.

I plan to keep qcom_scm_is_pas_get_rsc_table_available because
arm-smmu-qcom uses SCM directly rather than via PAS.

>
> Other PAS client APIs, including qcom_pas_get_rsc_table(), live in
> drivers/firmware/qcom/qcom_pas.c and dispatch through struct qcom_pas_ops
> to either the SCM or OP-TEE backend.
>
> Because qcom_pas_ops_tee implements get_rsc_table via OP-TEE rather than
> SCM, querying QCOM_SCM_PIL_PAS_GET_RSCTABLE directly returns false on
> TEE-PAS platforms even when resource table retrieval is supported.  That
> would cause callers to fall back to IOMMU_DOMAIN_IDENTITY unnecessarily.
>
> Exposing a qcom_pas helper in include/linux/firmware/qcom/qcom_pas.h
> backed by struct qcom_pas_ops would keep callers backend-agnostic.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-ads=
p-v1-0-798e8b7f7390@gmail.com?part=3D1
