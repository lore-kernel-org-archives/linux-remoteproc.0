Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798707670;
	b=RaH6JElFoCGk5y53SYya9P3mjVxBig9h5Eno3mXVPJP3ZghHQ3ifbeAA9AVrLOyR9D+O
	 YSCuwepj0XrlYbCOZVr6BDFnXmAQjgxoExWpZvGPmssnlUx/SBypEAMudqyIhMgrhcZ1N
	 +Vd6GQeefVV1Fl5ywaoTjanJ5T0U9Wkc8B/8ZCg2CRpHHCF6sxSfdbfboGd90RTms1UvC
	 yWdUIFnFz4EE6TTvswS0SXDGZa6orc9+Btgfxvy3OBFhAdTuBhyq/qaaV+5DJq6QU9t1X
	 rtHW7JnAAFouuFs+SZrG94oNM3BjcymQxmRpa82G4lmx6Mbz1qzcFs/ghkWy5AWudYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
	b=SFEFiX1IshhseXcyjXCPsS6TQkH8MiPJSfosI/kqwVZ+mXDCipHvdfgX57MsXGS6ZvFH
	 yjc5YnjnF5QIKEFQwDHHOYdnbApUsixWrhA5i+nfHjOt5aaifhnYqWY2hGusK4zmiCPNx
	 u0UiLVAv43DOrbgFiY1NODfHnjIVOG+qXJ+wvOWcWe8FON15QtUYkBLrHEJl5BTmKj0+I
	 ddSFQP7RNaBdbesRX2qkGy5OFL9LbjdVoI0HXmFv+psxRgxb+JDSfr3SJitYZMuDHUruq
	 uwuJrusZFh2jfi85e7qfs6BHlPVKCG2O/ldGoJX4efRB07Q+sR821vu0YKruZVw0U/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjvNo7Lp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B9C606A683
	for <linux-remoteproc@vger.kernel.org>; Thu, 31 Dec 2026 09:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B9C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjvNo7Lp
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95460a4e78cso947581485a.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 31 Dec 2026 01:01:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798707669; cv=none;
        d=google.com; s=arc-20260327;
        b=Ihg8chO2o+M+z+G1mtaVidu84s/ZH/mOjOaWKToUzcD3UmDeXlMu4xiSBEy+YEfmTf
         PRg/8sHZbBemUq9s09wZ9H3jdPABpwCYHH2gPcKkVN3qh0SLWx0UM0WrVpNpc12dz6L/
         2ThFHMX39olDR2jMnykh4vCEuz0kxmbGO0GITX1HXa9YvWH5gpHZMiuYU+DFIJAxvsbO
         NkXG7mbsA6BysfxZolP0JcSIAnfxDSOhWnXBbWp+9kO9uz/2hd5kfFy9UwQcKXyEkmEt
         FSbsAEGJyoSbQNGzTsrpKdpPh1Wf/4ovnjPYJYzg72J8IdxZ3UFY3BQiMHeocu6+x9fp
         ZVWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
        fh=K+vnG0cljFctdVFeEq5zI/Vtl8JCKKJKnObqJHv5Tw8=;
        b=Z/cG3HRzcOBtCtOuH6Dn8yjplSXh2HOwxxRGsXHMUwl00NGPuw1fpUG61sNI1fLQwN
         oKaRGvil7Q5LERRak7AVtDIzDxLC8kZK8ojEf2rUg5rrjy6sKevmbken0WfrB7E+6LGu
         HkB9Bu1V6xAqMl1K+8aTcLY8zU0Vh34rpQopkfrtIYZojmmBVnHxINMpe3l04nZ5P3aQ
         ZGaXQT+K7Bu21hE+IHJ49OzhislBMaRhYHdDb+owQRSsGTLL4GRN+eNSItiDQqj4BdRo
         K2KpTfdpVo5VubJBHPMxr+LfSW2VEyQf2cdci12uFho/6us+TC1nr45vfrasXD1XqeHs
         niFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798707669; x=1799312469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
        b=JjvNo7Lpy3FXuVIoOREZgJkPwveL3a4YhIYOURVTpqOie4XbGFS2R6ccvvl7kH8euO
         P5XPZa4OaGR8K6IXkoe9tc1HzX7od5h+QJCD/kyi6c6o9vH7jT2MnbPbzJPMeqWxp3Fv
         P288AwRl0fdRu+VOWsPxUjABc7NWgJEAD4ZaqwdaO4H84231NDdQl8BBLgbvJ7DM2UCv
         +4WH21V74zorXxZik3QWD5cG06FQtnva4hsDLZrLcg5cj0qc5cff/+mDaTRPeQSlmQsk
         G5CpS0vVsVkcRIMMlckKiYL8dUkYYWb2NkPmhNoX3wGj/uemVBlZY/UiwTgogavFa8nu
         aHAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707669; x=1799312469;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qvwDSt7kETPpKkG3e0A05KuVMJOB1T/Olr+SmDU0caQ=;
        b=vICDZRytRZQAi5yEZz+FYY5PzqoC9t1wJVYYaiZ0r3kFWPPAH4xmSqu58ikvtLKaST
         5dhMf+MBkmcfUVNgs0bRRc8nJzNtFPJshArHixESlfiw5oKvG4AtN0+FLpZv5+hHHrJk
         wco7MA/FLkz/sUFNLxeUdSQe0oPO/54KYPDKKmZHkzJvzuLiSKAYwOk77Vjbel7tTPES
         AnrXlQSzywp8gZau9fpvZ0iLmV6kGS5g5BWqoECT7fxEtCm7GmZHdI7k3ZVi/Mqmpxa7
         4QkLf07aiWj2gtO+EOcRM74R5cX5Sa2xBr8TQ7ZPbPeM+aLKHeKt3AerQ6DRoPWTwZOa
         H+PQ==
X-Forwarded-Encrypted: i=1; AL+hErHf20yj/SeqCWVEXFlCU0fJTFUtepRl0QWKLunWReJyRniEm9CvyOXt9Quk26K9LrwcYtog9Fk53QMd51OQyney@vger.kernel.org
X-Gm-Message-State: AB4q+uFI/N+YdUqoafnJHuAhCe1YOMoQHV5rP2arxMsst5Y9oP/hV4/H
	UOn4p40+6sQtnY30CbYXsntTS4Rp5NqLmgyJi5kOjT96R9LrJugy8k9cB9o7RuwrV4QhWhYEOoj
	wA1Eas9j57O5XDYDV2dWqmr/OK7ESGuc=
X-Gm-Gg: AZFdTZcJds00SzCIjQ2BKFmWCRDPbjzO/xwpKoYxlU5bXdu/bmXBCz6vQ0p02VuH40u
	Qcahn049Q7BEtHsG8iPyO6yY1li0h/8eWzRtulMEHWkbjG+odZWgwQdGl38yliy3Ic6QpXadmN/
	mE078Ueq6L9vVoNgiKB6X/7/UfKDGH16Holl1bvxuaqMgTjOvzfzRFZcw2XldyCfZuGvi7m0GCs
	LJwQjZv5kFrTC+pakzKEcp3HvMjX2jSH9NI/zRcG87kZ63qjIjTjRcaOwWTx0kUw4YzdzYPqHsT
	zsNOrWgo6QIXIQCe4xh3f3Z59WO08FW9bWHU2GrBhKrs1RAUM0g2twt+eMLLgRn/dyhB6FFsrnF
	NbmuvaTQ/2iCtOppoocrUt30mgyNBYTCkc62GmAcxqLyZuDEA/DF0Yx8G8XPZ
X-Received: by 2002:a05:620a:f03:b0:954:1230:ead9 with SMTP id
 af79cd13be357-9562b268451mr5359464885a.19.1798707669237; Thu, 31 Dec 2026
 01:01:09 -0800 (PST)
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
 <CAFQZb6JDokqu3xh7BJQm0p7T+1v2kjqdxAV4Au1zpvhvNYwbVA@mail.gmail.com> <04b1f2c5-0088-49d2-a443-6536d50fcc1d@mailbox.org>
In-Reply-To: <04b1f2c5-0088-49d2-a443-6536d50fcc1d@mailbox.org>
From: Duc Viet Le <levietduc0712@gmail.com>
Date: Thu, 31 Dec 2026 16:01:09 +0700
X-Gm-Features: Aa3M54pRnJ6yLom7fuauLpSOCa1ytRJwDEjl4kneaXs8S_fTsnnAZRa9ks-pdLA
Message-ID: <CAFQZb6JpCbG+qBQgStoR9y8BiApDvVHWK7BfPD4WTreeY6xpcA@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I've posted the RFC for MFIS write protection as a separate series:

https://lore.kernel.org/all/20261231084155.39401-1-levietduc0712@gmail.com/

Thanks for the feedback, and happy New Year!

Best regards,

Duc Le

On Wed, Dec 23, 2026 at 2:59=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/22/26 5:23 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
> > Hi Wolfram, Marek,
>
> Hello Duc Le,
>
> > Thanks for clarifying.
> >
> > I've now replaced the Bakery lock with a dedicated MFIS hardware
> > spinlock (lock 63 in my tests), shared by Linux and the R52 EL2
> > monitor. This worked on Sparrow Hawk.
> >
> > I've prepared separate RFC series for MFIS and remoteproc. I'll send
> > the MFIS series first.
>
> This is really nice, thank you !
>
> --
> Best regards,
> Marek Vasut
