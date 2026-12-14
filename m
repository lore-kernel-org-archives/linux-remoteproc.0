Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240992;
	b=TXIR5JB/O8U9U9+5Reah6aNAxy3w8EIdTLepv7S7bDoRYPhEO9bN82jrzektyaShsfdT
	 N8DuQAd7J5DZrHAZTY4oic9FiD2cx7yg+M36DqnikF2Aiu+zlJGq0lqc6v6nN0W4ngT5G
	 wEDzbwCGsVNdmYYcOCtvuAeNxp1+Ac9CT8XHiLD6yKBOPAm+n1n3L7VsiC/Qp0+m1UtiB
	 xL662idA05RG9igHSmkXE3cKw4aUCVoljIBhiQrjFvu8/459GjqRmpgWucKHs2YI768R8
	 eBhs2sSXJOrGLqsB5KmC7uzH2MiEKo50r1p+U9nl6TPpR1j/9HkfTBkCInhFgHZHOqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
	b=s1WYJ1CLdbnFmtqd9xW/mTRohZQsLNJEZu7UJE0HTLeE4lfrb6uDjR+nOK819k1A/tfx
	 GwBk7i8u2vJvoNRjtTMWISaQBfKPGwtxltNJrr5Rse7f3BkJPKDgqdTGDXyRfsH53xa0e
	 p6Gml2zPsh2ew1XTl8uCLMFEUZ66+kzcJj+jfK8UzoCJqjF+FJ2Z4n+Z1Uq3/ikI1gxLa
	 ZpFHQNdqdK6juMoOfpxF6fcCI+fXnRXgbFIMc8O+gs4saRh+U56yRPxQzzxhjOsN+x5f5
	 cuY6gUR3Yc7PgyeacwiEI2Xmkj5vTz2qD7MjBo8DJUYr5cYqAD0unEzsXmSaTRciACA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NdQ/lTUn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858FD606A6B0
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 09:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858FD606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdQ/lTUn
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91c847584b8so29046136d6.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 01:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240991; cv=none;
        d=google.com; s=arc-20260327;
        b=nLtmMxxbvR8Q5JPr23EgSZ5U5e1Ms1D4sr/0XJCT+oCsF5WFuG0gExqDxNPc9T2KnQ
         C/5F+TbklgcgK2xJYcJcuV6skhX/l6TlCXFss3UspwCLg39myvrujJxb5ohCslWSANBE
         +85uZ81zazV9svXARxenRelCnaO+FkY9e/3jqfUdYrcfnXt5bDOvi40rjQJWUSu6maQR
         5DbPWemtRzyuu4u84RsvOHYa/X05pQwacbc9zpVxPpuhY9bA1YzAwXQ77tykpJUciPh8
         YS+LlNePpLbk/6fqvLWchsiWNiHaN6OyRj8KLc/NkjX8/4djIMsOoAnk53AbwY6pvC5F
         5kuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
        fh=q88hZFFne/kwqdoP2Gej7Yx69X9WE0HLt6VzJE5xDJE=;
        b=HeJEt35KvKojxN0njgpeFs06EDcAVliQVAn3PWxUqLh+d3+oQoAWnUnrmKVpGH0Lfw
         Giw4lBSvNMM48FhTmS9ZbIP86y0g7kxZZAMMjuBMVX8HCDMF7Pd5RlJCOm++jOy0J0iq
         BmYuChWwemg/9O4AltdT6QJl70m/KLw1wNPkv8cROJouw7ERoBI58u0tMhlYySQWCMLF
         cBvw/DASMjbREduDL4b8z2mNafeIeutoIOIF9wzNLDUSCsVQ/jJWBM7265SsJLOoM+UO
         YW99cMRJavbzd6sWt8EQEoHQKDoFjqhApl33lrxioL4Ks8TbeU/OrrzwD7Zfr9zMAJCu
         U1Xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240991; x=1797845791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
        b=NdQ/lTUnYDHj1t1jRc+f/DHfG0+bNWvqUPFWwWRvTip/B9DRqsRhM9z8YQTDIUDVu6
         nW1l9CEp8Aj7Atk1qIjwobJBkRrXXQujFpBLUHGU3X+CFLjv/jfbMX02V0i2QfA0jRCv
         dO298NcECWjcfy1+polRYjfjjISxP/rXeFQuAgBPg3WqLVPoNrjxXlpT8glzJLaRVv4q
         qePx84IIIltxHwuelLfSkUrmvFbRyS4BoUHthjA764oKVz6CUBK7nKqiVFLnAQKS2ttT
         J+EGODWg9r91yoeU+BNEI+SvAfUkpYaNKCgBsql8KcGSwo8ttrSSlOrp81wnvbwRpRh0
         CL2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240991; x=1797845791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2NbT+fXb+JP8t1VtYz4OSPlyvsP99G+xXnMoqMQQV0=;
        b=1uaw/t3QYpUZXtwbqB5ULxHI5g9mqfbmjp/fTA9TsI/DynytaC2XGfogmEd8iOh9Pq
         Twyg0tXKzuGmhI6o5kz8FvGFxT88g0QVPG3i/tAFxabd/jwBU42ihVqFAgFthFYlE8ze
         Fhk/FYiFkgVi7Hv/NnWhkSUGFhrJhIoFBuSDjdBts/TGJ7s9J+Zy+dTFynC6ETe3zi3A
         bO78otJsz4h+M2GFpvKiR8lJtGrwuIuhVjmgJoyOOE+BbjOjorx8bBhgNOeE7QQmBo8f
         D82VOLzdx42KFhZDqId3Z/4vMAQpxlwefMBV5HKVB3DIXsZCg4pCq2U9MIOZd3AHoOow
         jJXw==
X-Forwarded-Encrypted: i=1; AL+hErHXRS4D2/ZMQYZU3w615S54nceFoOCFoQ+0Wz0ZpsCLeMhXnPzk4+LalJAscgxqkTYkbjMTjqT/4gToQs+teviq@vger.kernel.org
X-Gm-Message-State: AB4q+uH4fnK6r2vCKVDXLsq20d3CyltlcE4kNX+38jBX49hlEtZSBhne
	h29PKXh0xzKQRmPmM9h0+VIBuR5CoKaLYYdEcHcLlphMXKLGfRCaP2T4Rkp55Vaj8O97kcyXqMo
	R2eG7kwebgPFeiyGvGJTltvX8kUtgVzU=
X-Gm-Gg: AZFdTZeXu/pl6vAtE3nR00wK9f81mFdmD3X299BZD/0JPJO2wylUOOyFpOT20qHK4+4
	QWMcukjL64SiPKuKe4nMyRF+g08oxRRZ0Utnf4QC/mI8F9W6Ka8NdLgVRf5kPorQiEm67kXdu+q
	DsE445qT8j6cgyQYzOyh8zoW9YSp7Flme+iVe4UrKmNa+CSdv6jLw+KAGtLwKPZr6MazqFa13Bk
	sa7uaet/Ph07+846G3Jvhx6xzXzAlJ9kmaLzy8Jl4uhLjwuQf+CvdZilAk54KkgfrD1WSBpLE0d
	GznVsYXVhuOP6QOUMtIu/UXmefxMSo14f+LIZqdZvoGiValYAwjQwlMEL/0QdfGNiFzqDVE4moM
	C/SbHEjiIjZDmSlEbIztpTBctd7EEtIDs+Ak5TZs2OTX9V2W/2cqzGWvMYg==
X-Received: by 2002:a05:6214:5344:b0:923:f09c:8230 with SMTP id
 6a1803df08f44-923f40e9459mr129515126d6.6.1797240991408; Mon, 14 Dec 2026
 01:36:31 -0800 (PST)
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
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
In-Reply-To: <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Mon, 14 Dec 2026 16:36:38 +0700
X-Gm-Features: Aa3M54quJX7TJ7iK5R9hb-Zp_KeNklgiZIrus-uoaG2pViDmwbGumFbhuPocDLI
Message-ID: <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for the suggestion!

I tried this approach on Sparrow Hawk and it works. The EL2 monitor
uses its own physical timer interrupt to handle requests from Linux
independently of Zephyr.

I tested this with Zephyr hanging with interrupts disabled and with a
kernel panic. In both cases, Linux was able to park and restart Zephyr
through EL2 and restore RPMsg communication without resetting the CR
core.

What I'm still struggling with is the ownership of DDR and MFIS.

For DDR, I'm considering static memory allocation through
reserved-memory in DT, with the corresponding reservations respected
by the platform firmware.

For MFIS, I'm using a shared-memory Bakery lock between Linux and the
R52 EL2 monitors to serialize protected register writes. This works in
my tests, but it assumes that all users of the common write-protection
mechanism participate in the same locking protocol or are otherwise
excluded.

Do you think this is a reasonable approach for V4H, or would you
suggest handling resource ownership differently?

Thanks,
Duc Le

On Sun, Dec 13, 2026 at 1:10=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/10/26 9:43 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
>
> Hello Duc Le,
>
> > Thanks for confirming.
> >
> > The mechanism relies on a small resident monitor running at EL2 on the
> > CR52, rather than stopping or resetting the core at the hardware
> > level.
> >
> > The sequence in my current prototype is as follows:
> >
> > 1. Linux sends a cooperative stop request to the running Zephyr firmwar=
e.
> >
> > 2. Zephyr quiesces its RPMsg/MFIS communication, performs the
> > necessary cache maintenance, and enters the EL2 monitor through an HVC
> > instruction.
> >
> > 3. The monitor acknowledges that the application has been parked and
> > waits for a new start request from Linux.
> >
> > 4. Once Linux has confirmed that the application is parked, it can
> > replace the Zephyr ELF image in the reserved firmware memory.
> >
> > 5. Linux requests the monitor to start the new firmware from its entry =
point.
> >
> > 6. The EL2 monitor remains resident throughout this process, and the
> > CR52 core itself is never stopped or reset.
> >
> > I have tested this mechanism on Sparrow Hawk, including 100 firmware
> > replacement cycles per CR52 core (CR52_0, CR52_1 and CR52_2), with
> > RPMsg communication re-established after each replacement.
> >
> > One limitation is that this mechanism requires cooperation from the
> > running firmware. If the firmware hangs and cannot enter the monitor,
> > Linux cannot force it into the parked state.
> >
> > This has been tested using a separate prototype on the BSP kernel,
> > rather than the mainline remoteproc driver.
> >
> > I'd be interested to hear your thoughts on this approach.
> This sounds nice, I have but one question. Would it be possible for the
> EL2 hypervisor to directly handle the request from Linux instead, so
> zephyr is not involved ? In case zephyr crashed, the EL2 hypervisor
> could still tear zephyr down in case it received such a request from
> Linux. What do you think ?
>
> --
> Best regards,
> Marek Vasut
