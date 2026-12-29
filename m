Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509935;
	b=aDZrTcurn8zWpuFcyQI6lT7Mh08MVI5ZtcvsTuJE6izJASnUSor0lMPcffdwdTHxrVp+
	 DdwcgmTBNLIMo6SPa8FqlVlAOAyQoBr27iYMirIxP7rcU+31sXlHHB4iKI9f5s1HJo+hp
	 dRqMSByjevRgR7DSYRHSlldfVN4GMHXccPbNXZ0Ubn8pTMYo6e0Y46Q39WnhS+e5fBrUB
	 P2NmI4ScGQPqAe6NU+QC9PDXvEhNCE8bsdMGMJ749vx6VsjDwusf9E1Jh9VLiRD2zixah
	 tu2NoXKyelviV7kRBnT9SxZyXqzsXY5k6U8UIF4rseCxCXF6IqqAPna/eTi1dy9Xhyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
	b=5mZtMGCsbch0LD5x5srXbM2jKwh2nPhxxDhx/IAUpyDB073suOO1l+x5Rm/O3zWv8vqt
	 hTvolMHUMRzfuwftOkGj/q4slHNTP2OCVifzXl3liMcc/z3kXF/OGwSDkxLxSWxPXt9xk
	 ZT1/XZzpnDOTUrmcJrkFCPZHJgZhU1D4xHWS3M6xbjNxgndxHTHelof+5TUXInSA0I8f6
	 2qUEiBzA9Xa45bbjcW5Glfef2mzlyi1SGO5kY1pM3hA3xJNjuf8Awkg4dt9dqF7jkdMDG
	 RwIgFQinrTnjTLHpqZaYMzlzX+Pjdhub3m8cKf1jJJulyW/oU3PUcZKuFtNZq8ow9kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xabQLap4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9538B606A31F
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 02:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9538B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xabQLap4
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681f81f3580so4225175d50.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 18:05:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798509934; cv=none;
        d=google.com; s=arc-20260327;
        b=e6kAdPHTccmacMfDhBnbpoYcRsnq5DXaaK4WwnuS1yWlGJm3NoKGdMGwlyFhTeeI6p
         1CYGwg1Jq3hkVcvkcTlRao8YBvi219+jTVRjVYqiYfHkToE2kRlwUrznosFIj9LFVHbS
         4Dc6Tn8pRG2uFxg3eSCSLyfrrRrXgqv1bntuzlF7icDeAX9QJMHduJaLE56WFrxkUQYL
         Nqntb7G2RR5eQ81e5bjaPIip3THTZk4f/+HrNBOtbD9a/cJbfI7/ck8/IO8OJUjIcdGu
         2d2UvpEGHbYEIDgQPdt3GsnSFIAH+1dtaTiAQjSDdXBQTZAfuktiW3CrwTpqGwSnuPQ0
         iYig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        fh=6MvY86gztEkUKgxfSwF6pDoI+J5U3OYH33KijGkdwvQ=;
        b=pzVAsHBm4uCIaAPAtprNXiiab18rgbqlwnchXVf1dw1aNpzomteCfPPFQ+Pk3mjTzn
         oIrVejbKVwX9znuQxan/RBPPSkNHAZcw7RbHneB6LQ9ringW3lRNyzodbHZcEYKO7f68
         NaiyFaBC27nah/aegC5JdVTDZbGT48sfI7gLbzshDSLCiwDJXpZzbHKvi1tm/FQdd7RV
         mvBxVMfGWuW1Y5LIlJM19xo9NSmQFBGEaONmwwWPFhafC5SvILfOSRpOKa4gyKmLnjBj
         qfLWc0SlVQZD362DqFHPAYK20wku1604yZNvWh9TJYl1rXWU1H1J0eGiw+5V9ndHZgVT
         sEZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509934; x=1799114734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        b=xabQLap4peKcd7KA6M0q6IGFCVKRIobQCd864nQDYSgb+z7c/Q2p+uPKRlKKkuA9KC
         VrV/z42Ry5hX/bGM0wHhQqPXwlfTSTpG20o5xCZN2n4/AGa2QCeCFiqhhf+bFrt+V6Tl
         MCe28VoC50aKGTjrhgn9YffudyMK2LjxBAhId0pphslFWjvHW2XyxUp0n4GBHbU06TLv
         HzSVmUR5x5lr7r8gHO710rf2HppAmmaaGjIOK2kaOHpxkinCgn6gnsOEF8cBNrH9Qfvh
         vQ1UV9ZfD4OyHgPF6jja95mAAvQULddOGBtVILhW7+QCTMtWoDpzfgkq9MwRZp3pUCV8
         3NpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509934; x=1799114734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        b=OQ4xdyD5ePIru1fWtn0/mGivNW2f2bm/HrPXqrFcJ9GdnmvI9FoyPYOkfIrlYykapd
         GrxttphlEmHJ64NuImvuN1fg2LJxiTOHjHmNKQwe0xckx0KtyMho/l/21yuHkBoYB1j9
         kt1rPZnptpcS31XJBP21Dnham9YasXdXoVaAP4kwkE87ZwG8lH2+bSegG2vDs0MNYBvv
         PvIE/J9nY0ZPH4LPSrfQXWwtO2jo6FOdiPezhvxq6khAznboAkS0owpkyerLmsktQmlQ
         CG6uloABTwqHLzvna7U2FOOUahtue3YLWsX+zUFE5Q1SD4NhrSEhnk/ttq7QMONo92y3
         nfrA==
X-Forwarded-Encrypted: i=1; AL+hErEQ9ges8ZwcXbdYm1OS2+yiLUZiDMt1Nin+1dYXUasTIgve86M1Yw9zE5IaFMLdU76nTFTyFSCxtXyB8j3XMRdP@vger.kernel.org
X-Gm-Message-State: AB4q+uFkGDqNEOaBTjYDDOF7rhUzY5HhF/ITNsBZfH8CbXkkRzSXhqPn
	eilwrcvCXwYL966m2zA9ZcbLxIueM5kETm8VHDVAXb3zZIGcV6RVh+iFJTWac1vPyZotdHxQc7M
	FkTqPfR2kd1ChYJv32ai/C1Z8AbGbZjMivgRhTKlP//De
X-Gm-Gg: AZFdTZfOT3dXGSPUebC8WoNjm1nlrnOaGWq+1oHlD0wpYyfnKOfGvCJX07JHAmBcIGI
	V1sqluxlnQILW9tMr9e3tiM4KUbEHMxkhsoRRvzSdaxjGKQKURL9z8agtwMaC3X8vAhS1TkgZYk
	DRol+FQRkp+N6T+8OYlz0HTUiGbLINUDzrGQeJtskcdx1q6SZ4c0AUoZXD00jFirteNbgtSHzmg
	8/AkPfUntdhyRoVRBwspIbQ0MRw4ScE6/Vb4iI5aroQ0krCBpMWrdO4O0lfoF16s/ChIerOK5CT
	QBEADrgw7gF20QrlMhjsHbfIDpkSFn7qeqZjII+uAPKVMF1PTod+2N0oNP4Ne0h6OLpkTZIRMgB
	Gq8gm/gNJK51FBtA2uF2AM5at84AGI2Hikn0rCU1aIkTIjn9GFzLMwQt3gsEPKSo1ZaHFIPnBsn
	XGL5O0CKCIbExDrNI0okAz+y3njDe24LTBO12D5Yv8GQ3l7N0=
X-Received: by 2002:a05:690e:1698:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6820ebd7abemr7193543d50.103.1798509933548; Mon, 28 Dec 2026
 18:05:33 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com> <sashiko-outbox-291045@kernel.org>
In-Reply-To: <sashiko-outbox-291045@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 18:05:22 -0800
X-Gm-Features: Aa3M54oGmlayD-bMW9OLn7MV2-CdWXLN6Glq55h_dhfO47G7G5zxnedzAUVM_pE
Message-ID: <CAPaKu7T-aULubYDLtqXgMoZ-WaVPe1gGtDT-22BBirLwOD7hiw@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 5:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] firmware: qcom: racy ops_ptr load in
>   qcom_pas_is_get_rsc_table_available()
> --
>
> commit ea75a01f58d9886e117a0f3071c9b0f9be8cb6e9
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> firmware: qcom: make PAS get_rsc_table optional
>
> This commit makes qcom_pas_ops.get_rsc_table optional, adds
> qcom_pas_is_get_rsc_table_available() to query whether the active PAS
> backend provides it, and exports qcom_scm_is_pas_get_rsc_table_available(=
)
> for arm-smmu-qcom.
>
> > diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/q=
com_pas.c
> > index 7fb3eae7cedd6..ebf3df9821e72 100644
> > --- a/drivers/firmware/qcom/qcom_pas.c
> > +++ b/drivers/firmware/qcom/qcom_pas.c
>
> [ ... ]
>
> > @@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
> >  }
> >  EXPORT_SYMBOL_GPL(qcom_pas_is_available);
> >
> > +/**
> > + * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
> > + *                                      retrieval is available
> > + *
> > + * Return: true if qcom_pas_get_rsc_table() is supported by the active=
 PAS
> > + * backend, otherwise false.
> > + */
> > +bool qcom_pas_is_get_rsc_table_available(void)
> > +{
> > +     return ops_ptr && ops_ptr->get_rsc_table;
> > +}
> > +EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);
>
> [Severity: Medium]
> Can the unmarked loads of ops_ptr race with qcom_pas_ops_unregister() and
> cause a NULL pointer dereference?
Yes, but similar issues already exist in many of qcom_pas_* functions.
They should be fixed consistently in a separate series. This series
can be rebased against it.

>
> qcom_pas_tee_remove() calls qcom_pas_ops_unregister() on unbind or module
> unload, which clears ops_ptr with smp_store_release(&ops_ptr, NULL).
> Without snapshotting ops_ptr into a local variable, the compiler can load
> ops_ptr for the non-NULL check and reload it as NULL when dereferencing
> ops_ptr->get_rsc_table:
>
> CPU0                                CPU1
> qcom_pas_is_get_rsc_table_available()
>   if (ops_ptr)  /* non-NULL */
>                                     qcom_pas_tee_remove()
>                                       qcom_pas_ops_unregister()
>                                         smp_store_release(&ops_ptr, NULL)
>   ops_ptr->get_rsc_table  <-- NULL pointer dereference
>
> Separately, qcom_scm_probe() sets qcom_pas_ops_scm.get_rsc_table right
> before qcom_pas_ops_register() publishes ops_ptr via smp_store_release(),
> so a plain load also misses the pairing acquire barrier if a caller invok=
es
> this helper without a prior qcom_pas_is_available().  Loading ops_ptr onc=
e
> with smp_load_acquire(&ops_ptr) into a local pointer avoids both the data
> race and the double-load dereference.
The expectation is that qcom_pas_is_available has been called. Let me
know if smp_load_acquire is preferred instead.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-ads=
p-v2-0-4605bb83dce9@gmail.com?part=3D1
