Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797913426;
	b=P40TLDWkpKSrMyv+C+9k5OGJWh0nnA54/dfvPuuAuKawIULAinIRdEuFopVb3365xzGm
	 FMAyiCq4JcE1t+hv+iQw5+AC9p6pQHru4Zh6Jol8SZAUJpubBuxYiEcHSHoerwKP5XyJG
	 UwFCi40dvboLIV30PyMEV9oF0/bF70RuxEXaarPej2fBVmr9eOzEDhXLNB2UFkNG1ezBY
	 uoUFn0ZT4pDKf1oi8qaMfXYoj0vAYagl/YYFhz09L3CGP/YGHaIlEeqhmAOrn39am06XG
	 Bquvhe1gML3KG4ik2Ql5sUT3UL2LKU3RAagWve73EQ/30qlGJtpQ9RfCh+2fvO+bgaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
	b=tuUPHciUh0K/V55yB5bffXL6HieFojvCruCsruKp9Tj3687kWp/ztdXb3FARukK+Q7vY
	 7M63/uVrdv/uKUjTQT7LGaNdrGPiFqNdPg7mMj8XmW1he/gVhu5F+bCKaJSJcX6UPGar1
	 +ReyAeTJRxFMJU0LXANvogwJvjBJLwOPb72Pk7uuKDUIMMbfhEurRkeUmLSfogWydAGpH
	 FyiIuHx3I50M0SGYlqphSzToMbT6fNi5BoN4i9z7aEFSh6fExO3gIDqf+VVuSZAnt9Ivw
	 TSif4z4TLk71E4+e7kfKiVp9bI0sLZnk5dDXAjvmsYU/7P7btPHxllAjuBp2jKN4Qcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsuPgRMd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5309606A685
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 04:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5309606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsuPgRMd
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55f5dd35dd8so3606141cf.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 20:23:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797913425; cv=none;
        d=google.com; s=arc-20260327;
        b=pdpfV+z5KwTRefjejRRjYWsI7+JAznKtt4e2Qf/wW9MRaqOYFH+GhCd9jhjUGeGvZK
         82+RPjxqMOGVKVD0mJRc2qGOckn3vpCay8MdFKBaKLs0KMDB/q/mspjXd14uXrpE96Ze
         wTTnnV/wwz57Ujj/ZDeMDRP7LRGJm8Xk9dxVeH1dj46LbjaktYq8qlsIWfqksNB8rCbD
         26KS81VJCSSyP72sdWJcrR3Oun5AO5ag3VX3XYWXqDPpt1Fnwx4mo6ty0Zt0MCfDEBj1
         Oh0/i9ByfwwcoKGee8tk3TUsqxTiYnjxKSZVOH2tdhyAiJG5w8IeREgh2p9wJvJOrAVW
         jZfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
        fh=U7phIFF+0bv3pzg33KfnN08cTTle3qziZIUUku/DDeY=;
        b=iD1gCpFTWyMC5VnMCTPGiyrucWrX/lqjh2opFnQCrDRi6ilGQxzEU995C/WyCvXLEM
         WJ1rR/Gb940/TmOL9XcU7f2KZud4c/ImvGeN2S9gZJbl912dlGAt6Q52nHZKU0SzU/Ze
         vDSOFy455yZA30f49vRWmBSrBfC/6B3E+THanEZZqzIoSTk7qT8WnIW4okgW0tvGO7e9
         l3tWAL329lK9pSDVkuS0ZX3Empjv5EmI57u4WxLU058+buxghJ+8g+WjWdutv/sp2PXl
         H6QnkoenFePVCF6pbLg3rmorTBviMDxm+j7phL9HlkMQuEj8qqG3jgRVoGdF5Wm51ATE
         KTmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797913425; x=1798518225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
        b=zsuPgRMd4pIwAgDeRwSxzRw0U0L5YpBAqGBUn7MJAQdeU3hFRkFoxo0bg9tA+KFVhc
         1mGP4fRQnFUb9Jxzu4NJiW2zYpSVfo9EfZ6ivc0veZBXmlJ5JvHHG1ODM/If0SGDgSvO
         4eUpO9eqsSE+0KerXGfnmv0Zko5kxtPI1ppe4HRXSRYI1h8rXF9AF68D+kFyQsGGoPgI
         YbjBuKjmv0AsWe7xg59SqkdwtLpaPngcS4XZC2SrL5xgKCJWmYgFKsWa6Eodiu88ruhC
         1dFniqTaRVRL1X2zny1hNQ1Zvt1WmusqQa4ojid4MvcO7Y2QY2xT18b492NlQXCNR2tY
         H0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913425; x=1798518225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/bwrYp1cmkE8pH9xcNwlphEWUSGt0LdpVBtyg1MgCY=;
        b=DkjgWH1jpd5IpleF0AFrF9URfvMy46/QEOhAqaAf5t3MXWcp+mVfWYlawP0DEyRTPE
         1isvfp+kzs62uvn9U169Rn0b/Mqr5ZD4DuBo+0k3/GfxQWg4Xja0nK7ixuapFDCUbPYZ
         CdQ6Ble6hfv7CRofOK86WWZOAe5nT3JFLDcsGX8j0jlLb25PJKJyXSc9KpflX108V2D/
         EcdHgTEqTmmrla2KFGgt4KM4uI3ahGCA7qRIl79vtst1mUBQtNWDhPWAlvONUCnY43df
         zvgIUeqLu1XKthAiRPgCg7UzmewYJLBHw1jMIFsvwN3F9WGLp5K6OcXrS5ZoNATsPgUh
         9h7A==
X-Forwarded-Encrypted: i=1; AL+hErGB5ddmq3YfrQVRgrRl6lcZaxEsIWrJtLV+tGv/BmiyQLk0b3x5agUGGaRO8IGYwASrxrsxkI9Bgv1p1tJnufc+@vger.kernel.org
X-Gm-Message-State: AB4q+uGojDrXTrwmzYoncChryBqk4MwwXWoXNwCqdpyunTzNehze5JDp
	K8CTs4nVBV45Zq+QTku4F9GEHWa9AQgUtozaS90hljxtMuyrteTjFRSar+jUBAHOh3WiaGEQ4RN
	JMVhb7wy06IXjxBk2KCqsTGMsXPKg1+s=
X-Gm-Gg: AZFdTZfnbRCluBGNQKGL/OtReGXit1LV8RUsaGrnVXC8cn1nPeYkxCRzsAb61cBl1I2
	mo/9kwhzBjxl7ruFY+obzUXeT+nTARghTJyGzT7jsIcPPoDo87hI64HiM0dY7LJsCj3aDQuYNOt
	o6S5WU77FU6jh2W2ee9p0b9W5HZFmfoI/naPUSjcvXlW8qXbJuCtUEER7uyq0hg5DwywWVIGReu
	dbl546N0JDjA1tWooNUyXAswAeJA0SiC5MLmqldgxIIhN+NJ+AbTEqG67WQsQ9sBdAj/yykSIzK
	vWdTcUZyzItgVQhJMkEbGtlQ6k7Semb+CSy8sBAbpzDC/wkLdnT8+h6p/QqIzq6l8zhuzhbqS2u
	K6REUPrs47/YF0u4jvFHfHPIfU4yaQZVRvNZ30TsPqUMFkYbyVab2VaEkdQ==
X-Received: by 2002:a05:622a:341:b0:560:82f8:2a64 with SMTP id
 d75a77b69052e-5608f46c43cmr18627521cf.38.1797913424727; Mon, 21 Dec 2026
 20:23:44 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org> <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org> <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
 <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org> <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>
 <ayJq1bgU1gglT0aR@shikoro> <8d488613-e3cb-408a-9356-625d390927bd@mailbox.org>
In-Reply-To: <8d488613-e3cb-408a-9356-625d390927bd@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Tue, 22 Dec 2026 11:23:53 +0700
X-Gm-Features: Aa3M54qhxUKjvki2oudfIvylZ-dAuEGVbOI9jM4RU-ex32ufeXQmtf7iLR23Ta0
Message-ID: <CAFQZb6JDokqu3xh7BJQm0p7T+1v2kjqdxAV4Au1zpvhvNYwbVA@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wolfram, Marek,

Thanks for clarifying.

I've now replaced the Bakery lock with a dedicated MFIS hardware
spinlock (lock 63 in my tests), shared by Linux and the R52 EL2
monitor. This worked on Sparrow Hawk.

I've prepared separate RFC series for MFIS and remoteproc. I'll send
the MFIS series first.

Thanks,

Duc Le

On Wed, Dec 16, 2026 at 8:15=E2=80=AFPM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/16/26 11:41 AM, Wolfram Sang wrote:
>
> Hello everyone,
>
> >> Regarding MFIS, the issue is that Linux and the CR cores share the
> >> same write-protection mechanism. A protected register write requires
> >> an authorization write followed by the actual register write.
> >
> > Yes, this is sadly cumbersome. Later MFIS revisions seem to be better.
> >
> >> I'm using the Bakery lock to serialize this sequence across
> >> processors, including the readback before releasing the lock. On the
> >> CR side, the lock is managed by EL2 rather than Zephyr.
> >
> > "the Bakery lock"? Is that one you implemented or is there a hardware
> > based one?
> >
> >> This works in my tests, but I'm not sure how to establish which
> >> firmware components may use the shared write-protection mechanism.
> >>
> >> Wolfram, do you have any thoughts on this?
> >
> > My idea was to define a contract between all components that one HW
> > spinlock is used to serialize the write-protection mechanism. Getting a
> > HW lock requires only a read, so I thought this should work. For U-Boot
> > and Linux, the special lock should be described in DT. For earlier
> > components, well, you just pray they keep the contract :/
>
> Note that on V4H Sparrow Hawk, U-Boot SPL and U-Boot are the first
> components, so that is a non-issue.
>
> > I never had the time to implement something in this direction, though.
> > So, I am very excited to see you working on this!
> >
>
>
> --
> Best regards,
> Marek Vasut
