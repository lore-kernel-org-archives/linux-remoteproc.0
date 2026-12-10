Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892186;
	b=pekQJfuTgH0mv8RFBH6otJzrK3hF2UxD74WEzGNHU0acYlHyRe6hKySb0RFXSUV10djY
	 BXH2IhITcF7NLBsQ04rxOpNY1ECd8ujed2miAD8IF/PwFrH+rAmaFWo6yBAHIZhMvIcMT
	 iIldSMa6nMtHxYPpi5Z8DEdHwURRz4+WbOvx111+nzlyFz3NMi0qSulLjFH0CikCeQ718
	 IeV0nIN3Qjdy8+ejGb09XNmv6t1oAzr44j/CfqqpkIEbd88o3jlNvujppPTFIq/jtwGis
	 SkwRcogdD/r710Gt4kHIX9OBHnijZzM2NkEZ8oeeuTSzgUSBkdR9S8HXoIi4Jb7W99w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
	b=Tu1rOg4JHrhOPKHfKjubqntqcQ3PkQGbi1Yks/uHGj479+QPu20K6QI8wPGy+5t9i/PW
	 xcSDbjoUYjL8nyg8d//rLHrPjXW+FXoqbNTWMRuC5bpCE+TCZHYHf+THTJcZ/JPAX3Ybl
	 EYmu+JNbIUF3MKBLkXJEXoteOhfrwp/HBNj8Zo42b1tXnG5k8qzciFwBfZipBJaOxwxyU
	 NqHPnNXlmcZcNBQVI9XQWv5ATkH2G3fW3ZTcKTdtKGDOpNScYAbV6Kmpuc2FVhVVmoHGS
	 70bOPfut0n7wS5HEVkobOf64eNtKaaowTZDSYrHirXfeUmqPyxFmZs6AW3dmEfG7n5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTSVskg9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC26606A323
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 08:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC26606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTSVskg9
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55ade1de0b4so18788471cf.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 00:43:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892185; cv=none;
        d=google.com; s=arc-20260327;
        b=U8b8ZD5W9VsdW9new2X+tMvdS1eAZmhDQyBguHg7tzP1AEkevp8HRvUMeq0TlbFdXp
         J2elKek34iDfnOko7XBkWM5UoP3JjRAvT+EtgR7o348cjeoWP5ovv6Fy5fZolrdGCA2W
         1ehnknlAhban5oJXhs27CLfNWE0E2wWV9IUzmUU/NdG3UrT2OkVx7mBlqKjHamOi+KWf
         1+zT/4NqztoUpkLtERr62bfSRaFHGLKD1D/TmZLgE0YbvT+93tkv+LyyMzdYAhsoJ+0g
         aZDnUOkp+k4ejunFW544wUQhBqR9lw6wnGskNkNf9tx05bjI9IVkBWWCm/ODtifY3EGy
         09IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
        fh=TPdRp/TLPttj9cSglKxG803H4m5jazmHMe99oc1Hn5A=;
        b=KD+sJ7jnF0BlvMQZVsGdFC6IkSZmB5qk6unun5fsLkpxwa1NY0/hJSeOSskMvKgmHW
         61FVUr4MFv1q1S5e2wq4E4cSuFTcshG01eTrPEGLazVDSyT9zHqYwUaPHiANTrCZjeJA
         MdKwyUHQyvD//+2bPPQh1RYDR+UaHzSfYzo7JnPrd2XJNE7NvS2VZ9tlNNhB7hQqZT7r
         9kQNRydHQyLY+VuVHwHCQ7JyY7dIxNqpp9cp22q4VhbvY1U6SRsskJZNMYiwqs8VfVcM
         89CnTkjOoBlmcYOmdUih7zRIPmQCdMIbDpeKVjduzxLJP5oxuA9nNTdzbXkfE1MSPnOC
         jZTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892185; x=1797496985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
        b=nTSVskg9N9kFRy0NyONXI0sSJZpYUZbJdJ6USxV6/P+NExFSHIRT9w/gXz/z692mgD
         HAlmN0Fef1QTJjox4HOzChiaUvkcB2DjwVPkmJOVPTfatt+hLYo5gP8wmcaIYPvAnSvk
         Kyb1Q59EelAgrWRo/gQpim4eroglb1wbXMsANpvm/JwbuCCv2SqN0Npo2XVw+jjfGn2C
         H0qeiwKglxD/7NXv1D+8Jedb2xUKD80xL2SsAZE3rvqChYr7YzAs16tzuA1dJ9v2mSKC
         QE46TNqs8bzTL3k0gIFyyPrO/HMz9YsAHzTIHlrND/rG9/J+qfddMUdVVOVyOV1VtfcJ
         Zwcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892185; x=1797496985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0524ic2/yWM5pS94PV4stcTBpu/bJbGXd8VxXqqI3M=;
        b=rG57eI58mILqIq6hPCPLMdsdJFGiDtsiGfmimXFAm1w3MPiS3XZgXxqVdyGBx8UtJM
         dSjBORyoQPoW2O9o0mL/aGSwdnhl7kg6iu8ovyA9LPzZRk32wYmvjvbCyihtr8BqdXf0
         fLe5VljOKiGtVzK7CPFIXaq0L3CDm6ukTFj4mGzFAnvKmhWwgtDQB8SjAr/mrLkV+7wU
         ySdby6vG0TyEN3CCF+6/MPAu+Mzv4Za5VrKRYxW74t/2/xtMRNDcs+5WHpGteVbgjTeN
         rvFyY6/9IsH6qgmRNhRW6u3Wu1DuxVKfLXQtit8WHlbsvFyigErkDV6tH/FYczkkPwY9
         UHlA==
X-Forwarded-Encrypted: i=1; AL+hErGJtv+3yYaImgVazuuv4RFWvo9DMv/GYbSjVK0lQC8+9Yz9Nknx5mXfzWvsBs8bjz17YbC0E025XFQ7SR1AJ9KA@vger.kernel.org
X-Gm-Message-State: APuU4Z+ovqPbeSM/779ONeiSGXrFI6/RvvwuT7KVCCKjYQhb/8D5fKyV
	oI0s120J67/EQZFlyMedWUazKD7iSm0jwgg02T1csTSWe/FsKfvQQa3tsrVsF9L95oVwbRbqJPN
	/1HdILQpgPgQeKfMk9mLuTMz+ndGo6/A=
X-Gm-Gg: AZFdTZdSv6qNk5Zmq6KjpseUkW8sysUWM7vWwn2MRkXxyILyn0NWGFgk1OH676BxFmp
	zGx2w7YTN6nnYE9Go+n1UtZNoQCQcoNOIeVYXMYw3pgxN9PlKSanOmb3wWR5PjhUgG1O+aaJ7gd
	v3gC1XyN/xezbxJRASC/m45W1/wGZJi5QtBv+2tPSnR+ftYqftVxFSkFIjJCsLNB3lMHeIb6K2k
	1b5oEjpRYHNX7Y9WqF/s94DvTttHdsXHLs5YKfxIgbHUW1T0nfTHsb92IE11n7qv+JmwRawtQy1
	+ZeP6a6dxwV5J7jblqQ1V3r3luJ+ncLDpWfhP7yj8YHG99zCMcghVt3OaL/gyhAYqtPKAT3+NnK
	Ec3fNTlczFZTTSRThYcpMChEOO9CWFZN9gZK+
X-Received: by 2002:a05:622a:613:b0:55d:776d:c774 with SMTP id
 d75a77b69052e-55e7da30d0fmr79132511cf.31.1796892185191; Thu, 10 Dec 2026
 00:43:05 -0800 (PST)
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
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com> <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
In-Reply-To: <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
From: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Date: Thu, 10 Dec 2026 15:43:09 +0700
X-Gm-Features: Aa3M54pfmDcv6_WXALV1Pd-7V2QwQ22oPnDSG06Ja-7TKt5e51A7SeucdiFfb2o
Message-ID: <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-renesas-soc@vger.kernel.org, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

Thanks for confirming.

The mechanism relies on a small resident monitor running at EL2 on the
CR52, rather than stopping or resetting the core at the hardware
level.

The sequence in my current prototype is as follows:

1. Linux sends a cooperative stop request to the running Zephyr firmware.

2. Zephyr quiesces its RPMsg/MFIS communication, performs the
necessary cache maintenance, and enters the EL2 monitor through an HVC
instruction.

3. The monitor acknowledges that the application has been parked and
waits for a new start request from Linux.

4. Once Linux has confirmed that the application is parked, it can
replace the Zephyr ELF image in the reserved firmware memory.

5. Linux requests the monitor to start the new firmware from its entry poin=
t.

6. The EL2 monitor remains resident throughout this process, and the
CR52 core itself is never stopped or reset.

I have tested this mechanism on Sparrow Hawk, including 100 firmware
replacement cycles per CR52 core (CR52_0, CR52_1 and CR52_2), with
RPMsg communication re-established after each replacement.

One limitation is that this mechanism requires cooperation from the
running firmware. If the firmware hangs and cannot enter the monitor,
Linux cannot force it into the parked state.

This has been tested using a separate prototype on the BSP kernel,
rather than the mainline remoteproc driver.

I'd be interested to hear your thoughts on this approach.

Thanks,
Duc Le

On Thu, Dec 10, 2026 at 3:17=E2=80=AFPM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/6/26 2:54 AM, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c wrote:
>
> Hello Duc Le,
>
> > Thanks for the clarification. That matches the approach I have been
> > using on Sparrow Hawk, where the R52 firmware is started from U-Boot
> > and Linux attaches to it.
> >
> > Thanks also to Mathieu and Wolfram for the feedback.
> >
> > Before proceeding further, I'd like to check whether there is any
> > ongoing or planned work on Linux remoteproc support for V4H,
> > particularly on the attach side.
>
> Not from my side.
>
> > So far, I have successfully validated attach-mode operation with RPMsg
> > communication on Sparrow Hawk.
> >
> > I have also experimented with a cooperative parking mechanism that
> > allows Linux to replace and restart the R52 firmware without stopping
> > the core at the hardware level. This approach has also been
> > successfully tested on the board.
> Could you please elaborate on this mechanism a bit ?
>
> Thank you for your help !
>
> --
> Best regards,
> Marek Vasut
