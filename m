Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153397;
	b=1mYTFzk/qXMj9EbX7uPMUhm8kCHs44KMXdR+yQ/aGmXZe50RnW+o+9cWlJnLWeThEWj9
	 jCV3IaRYZB6tgefpqTkm0e64vJABpX2/6Ijv1Oa4DaU/TcbDNdi2U9A9Uc8Ekgr27k38w
	 s5/Q8P0GTTFPohYr01tUiBjiydJuKs2N7jNVGYQYZs34xdo7tJsNmASsG2/ocwTbg1dj9
	 8EEXaIUa/C9EuybjqQ4AgIpPMRdzJGyggIBYhE2F9NA3XzWrOZFj9RNmHUKiE5g/h/eip
	 y/ed4c+RMlClWfa6qM2XlylsnXybo7lVqMJq3fjoE3AE0eAD0AzvazLtDs6FRUAmaGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
	b=Nb1wG06AD75Q2Zt037PeAZxF5aRLH1xBvAE64vhOfkJqTzV6+nE/kHEHt8XmH8cb6fM5
	 KY3us6uanEs91aWop0DSPOzhFj8bVbufGb56pZ78tALtmPmkLG0kdTCm8roaSVIvwzFn0
	 Onod5HgV1SMdAxe6haadpQmc3QEJiA7d7LPyqXnRAP+NSOJaf3XZtJIcfEydDKC2j1hD+
	 rk8fH10nmP4ryEB4yCMN7VQcuyN4F9KWq7UU296OUL9xw0tsTJPIi6kg+48R9ejtT0kWK
	 SlzH+60+izBlg4bJOeYEsApTQEFXbDfH7ZdZX319W1f5hrwhW0m2SRAUGDm82FDz6nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WU2C/asP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6628B606A320
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 23:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6628B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU2C/asP
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7bf894fecso36156437b3.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 15:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798153396; cv=none;
        d=google.com; s=arc-20260327;
        b=YzXVVh3ILs40dR+3nqERcs/hAeLGwNmWo8560PH9Lr+4hKI79EEFdRklN13vgL9oTX
         l2FGZ/WIg9Q9Dc/4DH36Cj8EV6g3TVRwMqnV5p6M+HnOqteqCswV48B3KCKRnDJ2n241
         vCDTLWA1YeG4Ko5ZzK4/tRP6BJtvYdlTP5DaTIe9F7ZscJrVJJc1DdTn2FIB2qtXgDex
         k6s0vuv3RFz3snD7ggSCht+jr+GhtQfLXsb7ICqATlmWPU5ZnAdWU+z59eOyHnOJnvwY
         5/i7/8rIBTv4uHsquDAToOM6ckqkWJDTbnmtorO6ASCbg5mZaAYeh3ZBgit/b1Bs45xG
         04ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        fh=uVmRThW2XFbhmZK7AtUU/l51Xj5PU7T2YA8IrwZjslM=;
        b=PWg1Q8PBpqYoXHDj1DVJ9IBr4kB6ZVPi8q/85zFAxh4U7Z1idKdWXKu3vUyXkUpA/1
         zM9h5iTlK8jjaH23aoGqalzVGxb2TMPeshd49A8/FgVwbU3NqIHnEhQpwh+Zv5YcbKze
         2e8jRyhnoaHYkIgW+tdrxQ7LhqkLIQEE0w/srcxcO1M8384X/CjyGDG7hErzU8JPQfNY
         ZUT36NEv84qqM3Fb2xurG60hd7ThmzpxVoe1mlQxyOYAN1ZF/VYv7Dw1ejbBh/UMfkfa
         WhPsue+UaPJUgN6QEaM3xKhWa8ODEKzpkQE3wks18MEz4Q2tiU3lxCR2YbqeCLd+rfun
         8oBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153396; x=1798758196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        b=WU2C/asPGquENLMoStsW+7ZI7d5XB79H1BYKGRXk2dnDEySREgNmRqVMmz/Bon+3+7
         7/+8np0AruwGL1iomzhig4XxXNfsZ/YsopMbKSCv6Bue+hbGWmE3zORYBbUJ39ylnxo+
         aDZ7aMHL06smtwnCogyVeSu5L+k30hGQPHn/Plml8em6lGsOGS4SwGl0L/06oGyylDKq
         M3DlRApYe8K7VR4f0GTY8o+O24qSu4ZpDU++kGfjVwyibZFJBkrINyEKD68zGwcHMrfJ
         8yOTDghWP2C/660kS4W5IRuZvi6b0Wt/h5aKcfJL96d9aa2noxgjJGJwsTnuFgeAoJ1P
         SQEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153396; x=1798758196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        b=0M30VGNyghfA4xvltYDCzJ9MLnSzFzDJ4jsb6x2qHLkRftebvKC+wXv8wmgs0y+KTp
         pGfFfg6eEZkIa9CFDcKkhaEY2FMWaNDOZo6061x/T1fewD7wOk8ohhYZnv1DjiU2WeZp
         n68IymIM6wNvCZUnWppPqI4XWv8HUfZP2kmyQsvBpLo5dciCTg7xTiuBByKkYAIPLtMP
         EW+zIY+Zl5Lqhx79cdx5RuDDFK7Jh2IZ40gJ8XPXKSZlDosS+0lQywQqUwAxzELvyZEl
         MQWRVH8p/8sytdY0QOuRARpQhsTL8QqX5CgAb4Gqzv+0L8d5jP7wLRnIdm7zgPNEYCY3
         cJ2A==
X-Forwarded-Encrypted: i=1; AL+hErFgVcJW+S8cPMlr1Q4VR7yVMaEtvOYCekLxxJ/DI1SysnkxrNHtUC5gMTLqQLTPZAmczhaRzh8fKgawx8vFdtjr@vger.kernel.org
X-Gm-Message-State: AB4q+uGFTLxee1UjkHxa13b90utlWyVApR9Tw7e78z8B3wt4uMqxx/w3
	f/FA8Gqxbmbgi2JrFl7pGKy171P/5Mlz6x8KOgyOgYLDu7UJ+68j68k/1RGQP2uAWdQZaoM4D+4
	4KEhOiNFNfzlCKR08AFBB+uN3NnAvbzbp87ctM6fCjg==
X-Gm-Gg: AZFdTZfA7ysmtfnHjuO1hHYtTz48ugYlYiA8MwhYF9ox0chGS/I/RadIVmdGdieD4ks
	mx6dh8srx4YMX4V4Yo3OetcuD9guw0e4NSYDM02Jb8FgSZDzTTt3HehXvLcLMeShOPrVWqIVJ3H
	NDXpiCs7ez+9BxMRvN3enO+d4RfYLUVnPeSuyngQ0LFiy18NWPW+cUAp0Z0MA5c7504K/GaogTZ
	DeAiyN9QNKFBF4BNYGhkt32JhAYc8XUKavgwFm2mMZB+gbF2PwzuZxFrco/zZf1eK7eScvLj5Iq
	XVjq0R9WW+QbmzPETnU3sD+mFiefxgT8QaNqc90Cc1YjQjHQiXyjXxN7Q2IN0cGG3hCd5zJOSpP
	87qDU7qvElMHzqKHQrBlUIz3L98uB64W/6VE/0nSiKZ8b09rqOzCJpLcEflhHv9JjFuHhFUJvSB
	IgVuSOQZj2azqqtbbHmK9+wrTPWo1OntPlxiSMfVCkdnVWWA==
X-Received: by 2002:a05:690c:ec2:b0:8b8:ff0e:4307 with SMTP id
 00721157ae682-8b911a6d8c2mr41398427b3.25.1798153396279; Thu, 24 Dec 2026
 15:03:16 -0800 (PST)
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
 <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com> <sashiko-outbox-287679@kernel.org>
In-Reply-To: <sashiko-outbox-287679@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 15:03:04 -0800
X-Gm-Features: Aa3M54rKwCnW3lBzg4d5b76jD_4EI0EPtLls3hYVqHHYWMAQTxPi30kDjZlcN5E
Message-ID: <CAPaKu7REhJUTDyS3F6hnki7vqrQdfR+5UNHActBzRqDLfkFMAQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] remoteproc: qcom_pas_probe() clears has_iommu under global
>   IOMMU passthrough
> --
>
> commit 6f23b40746d03d1c8dc153c62cf172647805de9a
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem
>
> This commit separates use_tzmem from rproc->has_iommu in qcom_pas_probe()
> and clears rproc->has_iommu when the device's current IOMMU domain is
> IOMMU_DOMAIN_IDENTITY.
>
> > diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qc=
om_q6v5_pas.c
> > index ff2483529d739..eda35ee2ed6dd 100644
> > --- a/drivers/remoteproc/qcom_q6v5_pas.c
> > +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>
> [ ... ]
>
> > @@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *=
pdev)
> >       }
> >
> >       rproc->has_iommu =3D of_property_present(pdev->dev.of_node, "iomm=
us");
> > +     use_tzmem =3D desc->needs_tzmem;
> > +
> > +     if (rproc->has_iommu) {
> > +             const struct iommu_domain *domain =3D
> > +                     iommu_get_domain_for_dev(&pdev->dev);
> > +
> > +             if (domain && domain->type =3D=3D IOMMU_DOMAIN_IDENTITY)
> > +                     rproc->has_iommu =3D false;
> > +
> > +             use_tzmem =3D true;
> > +     }
>
> [Severity: High]
> Can this clear rproc->has_iommu unintentionally on systems booted with
> iommu.passthrough=3D1?
>
> For Qualcomm EL2 PAS remoteprocs where qcom_smmu_def_domain_type() return=
s
> 0, the IOMMU core attaches an IOMMU_DOMAIN_IDENTITY default domain before
> probe when global passthrough is active.
>
> Clearing rproc->has_iommu in that case causes qcom_pas_parse_firmware() t=
o
> return early without loading the resource tables, and rproc_enable_iommu(=
)
> to skip attaching an IOMMU_DOMAIN_UNMANAGED paging domain and fault
> handler, leaving the remoteproc in SMMU bypass.
>
> Could qcom_pas_probe() check the firmware capability directly instead of
> inferring the fallback from the active default domain type?
Will do in v2. It can also fail early when get_rsc_table is not available.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-ads=
p-v1-0-798e8b7f7390@gmail.com?part=3D3
