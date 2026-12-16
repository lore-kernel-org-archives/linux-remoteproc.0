Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797401807;
	b=a7djeGq/AjK1edhf6CiqUns78PJ8Th7O1QPvjd00ObcjiQa5igJDe6FIN5Ft/g+9ZVp6
	 xTvvIWTpLdadTKF/aH+UfUANYFIv7oIfMMoWTO8wylMAqvuhkuKeUhtHGXmOR6vej1lOA
	 97rk0wqjf5SfARIv4RZLJJRev7E3wmx7I6Ty/1eka075YJl37jiN0gdZv5AN0lICT0FCT
	 ZM+mD23PtN37/WTSWfKUHOlEHHm6mbVHOiOWqhTt6Pv3peOYK5bEBgnJoTW1wlwj9Vjel
	 ZbaI5qzgqCACQMEBA2655UKsQ3lq71/4/r/Er8mHg4tr5xHdzVzJ8LvIlLMT+ZIGwrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
	b=K3C3VcnrR/6aJsLmFoyuY5CjmuuvmmGRhnahnuzY9SVGdAdBy7fxOsxvLxH3fUAbVazE
	 wl+DVvGkVyegeVGbXREVe5Eo4nnC3AKHSUsjvOLQ451kA+/SM2gI9E512gZx399vep0dh
	 /Gm9XBpIOk3NXozzziBWe0ez9swNgppeobOGa++0VjVnUY2kQQ+gh+A/OQoy59a9A4bmr
	 dJ/wPn6IcZJp+yB1wLBKvECTMZK2gwi+ZXqhZu/JPe26AHk7NNzkJLj5HdaPJw9/7Psqo
	 wR8T6ls8kEKqDyHFOQFN+doKc2krhFdGJlWLznkWvEzN1aERf3U/kIdg2oF317wV9Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTyi2O5u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4781F606A31F
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 06:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4781F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTyi2O5u
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eafee7931so18332981cf.3
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 22:16:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797401806; cv=none;
        d=google.com; s=arc-20260327;
        b=mcUQsOo5B9yaGTuxGj7m9m7taaLpFttHIKDkGBoHUt2yx6uy9DGNENJoIWOG9YTIqA
         oEq/qMOhDwMJh3s+KR2c7pdui8K8xPjaJL2A3+NqWDZGuZg0K0PnOojDGanmTwFoh9St
         trE+WlpklHDIw45HuSmV2hfSIGTSwtJ9P9h8J0EOk2Gb1fs2c+isTrBAZqzfC3NBRj97
         z5RLtUg5jFMjpQzPvU+hdmvVV1GKASFgXvKpkaIj8BEb6UCbAjqByrZkOgX3hfSUFiHk
         Dp1YmET92dwND0Kgre5W5rhuXiQeRbkgo1l2nv0M71GaEZCcBg44dAZyy/66+qqmi2aJ
         ZCnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
        fh=9dRRRz7RpdGO4Xc37cRwG4PMB4GbbLUxdksGFk2NLck=;
        b=PfaNfutnNeDeGNNAAStEM8MKq9xsIkKuY8z/J89LkUbz+DONmvFqejo3Ov+qn/l9F+
         vAqQksf/ua5c73ukDTpt7jcw/Hn1+jH9vOuPZMrnz9wP+sIpWu3KwLfMlUPdLP2rkGfW
         dCghF7gXtJ+j2H1KO6GP5fBwHT08qX2lNBCuFlBlqqfGgCbPNjhfOEkX8mkbi16vYqn/
         2rH9e+DFaER9jLDPE58EhKp8iENLKqorsjBtERfOD6MwxNKioW+8FtOkpn0NwETjPRC5
         s+2hDn7gJWzxEI1hiPo2uuqBDFB6MWhNbe76OQWOTi7YDpAlJelfo7GyrxlDSnE/YFL9
         9Gnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401806; x=1798006606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
        b=OTyi2O5uVhQVOAWUEAdIkDJii9vkDvTM56BAWM7o5pCLmi5+WOVBXVOxtTNCLa1u+h
         JcSENQKTWZHarnt0VTdQIBbt7awvDQOKW/Bki3bR1YKRcCKzMdLY4UUdQoW+krs961ej
         BGLD59dfg2K4bvU+DJ35bRXKwsiU6iGgguAI9GihjBdynNuo3hj0DbbVLU8Lxow3OYFZ
         N88OaWZSCTHsR8gbY6TiWvRL9G1XskEmgP0sEd8JJwL5L8dZexVrbSgNzlOXgSxFflPB
         xVReHgwwxTeYNHyn3C58DKCMPxWVOKnCJQCwAaioXiiQAoEEeocGTQqt1+Y5j/9+AGZX
         OTMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401806; x=1798006606;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBoWPrfPzrH3N8wy146McmC0HiXfAvnFSm5UUM3lCic=;
        b=Q0mZ0VPT2XSXO37zhwvWsaCI4EjqU80VHDvDzBcS3FbnpMVG7n7O5gCgTvkQGUSGxX
         QfV8Brii9gqzwD9kar7cU1gOpvGKkBheOXrjgKlbHAfrAemAxYR/5ool1KjDJ3tL9RzR
         L4AXcBOZ1wS+6QY2rMWgkxZpUB1Oe4OADCWbjp6T89FHqtgJALE/2X/u0WbHrw0vwfiM
         EhpcE6cObFNDAsrIaC1qn/Yp7Xx1RqK+G9O3kiqRFRbSRjlXgPL2IuKQOYQZpdL6LulW
         K4FQycdPntScOddtWj9WTAuDDVYzWYTYFrAE7A9ZOAgWy3F3PPi+KH0/rZDPiHmBhK17
         VMxQ==
X-Forwarded-Encrypted: i=1; AL+hErFgvAKuHkS01MA+LHiAQz6NJp+2AqbsR1VOI53REWgbddj6QqqCJltl64H+LEu/4cnISDgzDBI87Seki+rLBUPZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHD8b7I/BssC0xm6QKMjo0BfNNRoki5j2U1YQ2V4wNYpDa+p3mE
	DYiKq/qop4BVEkUVxsmb8l6FyZ9nvRUCytp4kQKkEtbdmghxMMNShzh2AoVLn25jp74bUvBOIWX
	tINLXvXb7ooUkFe4jcforMLv9lHGJrk4=
X-Gm-Gg: AZFdTZdRYwuEMVWOkcVdieVAaKH/m/IPW3EKHCaELal2lG2GrquP102MTIPtWFTK3bo
	Mw5SAX11PJR1c8qjXienSdUSgtUPAgHnyStFPZfQTPYKRwhjWAFv8ZOeNt2zTjKqz0VKqgT5HNb
	ZAb7FNiNsHcoO8H10JIuQpKMRhxFPR/JwIUBK1KaPVPpswR4OE1XecwdCj4QdtqjWxaWOeJbtdH
	CBmzkS21a8TE2HtYGMXtzwXHHPU/V3oSfOvM3nGId3Y5wT6IAhMXeAuwMw9Dhsf7SLO7xiSpVWD
	Wx9UuplrmNPeURvLMvqUaN69SOitkIyrHnXef+Ehwm/r78iK4A3FssEN5kEG9vvmFWsd7mnt6EE
	g/YXYSK/6jkipUGyQPM+fFrfCAZgXP54OnMUttnn4r/79qHMmgwyG6r5bfQ==
X-Received: by 2002:a05:622a:650:b0:560:3107:4186 with SMTP id
 d75a77b69052e-5603fd21edfmr20125281cf.2.1797401806168; Tue, 15 Dec 2026
 22:16:46 -0800 (PST)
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
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org> <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org> <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
 <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
In-Reply-To: <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Wed, 16 Dec 2026 13:16:54 +0700
X-Gm-Features: Aa3M54oHBhCEXcALdJmwHdRofD_sxNbjSG40PXrjl_d6g4_RyTUwNNKEFUixcA4
Message-ID: <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for the pointer!

I'm already using the resource table for VirtIO/RPMsg, but I haven't
explored RSC_CARVEOUT for DDR allocation yet.

Since the EL2 monitor is started by U-Boot before Linux boots, I
wonder if we could keep a static reservation for the monitor and use
the resource table for the guest and IPC memory requirements. I'll
look into this.

Regarding MFIS, the issue is that Linux and the CR cores share the
same write-protection mechanism. A protected register write requires
an authorization write followed by the actual register write.

I'm using the Bakery lock to serialize this sequence across
processors, including the readback before releasing the lock. On the
CR side, the lock is managed by EL2 rather than Zephyr.

This works in my tests, but I'm not sure how to establish which
firmware components may use the shared write-protection mechanism.

Wolfram, do you have any thoughts on this?

Thanks,
Duc Le

On Wed, Dec 16, 2026 at 11:48=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.o=
rg> wrote:
>
> On 12/14/26 10:36 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
>
> Hello Duc Le,
>
> > Thanks for the suggestion!
> >
> > I tried this approach on Sparrow Hawk and it works. The EL2 monitor
> > uses its own physical timer interrupt to handle requests from Linux
> > independently of Zephyr.
> >
> > I tested this with Zephyr hanging with interrupts disabled and with a
> > kernel panic. In both cases, Linux was able to park and restart Zephyr
> > through EL2 and restore RPMsg communication without resetting the CR
> > core.
>
> Nice !
>
> > What I'm still struggling with is the ownership of DDR and MFIS.
> >
> > For DDR, I'm considering static memory allocation through
> > reserved-memory in DT, with the corresponding reservations respected
> > by the platform firmware.
>
> Would it be possible to use the "resource table" for this purpose ?
>
> https://www.kernel.org/doc/html/latest/staging/remoteproc.html#binary-fir=
mware-structure
>
> "
> In addition to the standard ELF segments, most remote processors would
> also include a special section which we call =E2=80=9Cthe resource table=
=E2=80=9D.
>
> The resource table contains system resources that the remote processor
> requires before it should be powered on, such as allocation of
> physically contiguous memory, or iommu mapping of certain on-chip
> peripherals. Remotecore will only power up the device after all the
> resource table=E2=80=99s requirement are met.
>
> ...
> "
>
> > For MFIS, I'm using a shared-memory Bakery lock between Linux and the
> > R52 EL2 monitors to serialize protected register writes. This works in
> > my tests, but it assumes that all users of the common write-protection
> > mechanism participate in the same locking protocol or are otherwise
> > excluded.
>
> I am not quite sure I understand this scheme fully, so I cannot comment
> on this. Wolfram ?
>
> > Do you think this is a reasonable approach for V4H, or would you
> > suggest handling resource ownership differently?
>
> For the DDR there might be the possibility to use the resource table,
> but static allocation might be just fine too. For the MFIS, I cannot
> tell, sorry.
>
> [...]
>
> --
> Best regards,
> Marek Vasut
