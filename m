Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795946584;
	b=b2hw0CfSgrYRCu8a1HYGIu/QKmPXx8id0UKjgpzNXQ+QNzBh+9ZmyJtwYWvwihDjg/uf
	 tHJomtqyy5wQ2tKd6VjMlX3jHxQkcP33S2GnFcAB0NyTS/TWUSfD4Ut+/1LzwhcnOqSRo
	 JIJlKSN5CZmE036LrXvC7jWBag8QgC453ZbkPKE+Sm79vZNaPowiQha9zCQ596uq+Cq3F
	 hJHgA9A3e15p2xYO3sFTS4SGJgerMTYcmI96QfLXw336DQL6BvrorZ5YB30BpphIRkBNC
	 t8qQYmlISo8DPqw1mVIVneyl8k5+hNYg0hghxz0vfusBzpWyGXpM8jOcl9n2Q5/mLWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
	b=pvHMM6osOQUvgNMOH6opq278V3DeyvvCXbm/prRKXBKg8W2t6lYupqyEc9YCkeZg3OEA
	 N8L5wFPA5CjrJq9uVJBfDZWPzuM9SfrUjB9+uDialMD6w+HsqTiGDUaOUKoUF1EBifYqx
	 h6JCrI1W1BjJUvs8aygWwYqTwyvFjUHqpYnK+a/bcfI1mTNJNhc2FGz+lBMgCoSJF0Nfe
	 xaWdCBlDZD4vd8yc6GH5YjCWkgv6ykEKgzYD0UZmTGfkmgrAr7cNxph/zPiIcxvTTf25v
	 23MFKDhBZy31CIBODePRMngYB4+/+UPL2dhPtEp5t1WfmZAnaJnj5s2xk3tikA8ur7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619DC606A31C
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 10:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619DC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f20b304c0so863828285a.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
        d=google.com; s=arc-20260327;
        b=ciHl07vSUjOjCqKYS6bprKCV8y8zzZdohcV3so6B0CquSFLkye6U64QYuOEksZi86K
         Shknpsv4cFMVC9gfhqmDVxQgc7tIH+Pb4k5K0rXVSeBNShyLLr1iHAfanoexF5IasPAD
         pwXWFNdGA5MihdBuKiO+ysPXd48Z0dUKV7vFEKx55HPsfbAhj0gugUSPHDwHFLKBJKFP
         y2fG0CM0kURzpHsoNBMSP85JcQ0rZL1zHezC7LIJcdcvZAvpoe7zGow4yvnsxq0AncfH
         fzfgQPx1qX9K09nvt64wdB19v7I4jcxXdH9LwBMvGGbSK7/g5G7MJu6C4vGtKpAKjP1G
         vrcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        fh=CdhR7CCdLZHeEbxuPf6oxZdtoZwB3GoP+qy5c0wq0TE=;
        b=QbQFheC8EGbOoEuVGkm8id6XGvMDaObd2urEVL5eRvGNaAGoD1VKDwzBiH/EczB3eE
         emvNQWTQbzq29C4i1kZGJTVvCA+wJJD8rKLAaotFdQRehKx1oYbCoBe8fuFzr3bSKPJf
         lK/CJVNJnMOO1utwoU1G9cT49yfJzlW04wCyjHMPtw1G8Q0tEOgRbBcOCg+Z57kAbCvd
         T7RatfG0t2NEdUpgvrdT/CdhWFMBXaAopRtrkTfeIw47W6QgsWPRB5RHoILbudLDvc3n
         pDvnE2H/yqvo5dWiW/Fwh1eriP+8E3cyUi9ZTYlWnCtYdw1QcNpTM2BR/r/OSOLRsfQj
         xAvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582; x=1796551382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=TRApcy4IPpYImom3G9v4YLlp49KyK4XkjwqNZUw8pRY/wJUBMgl2QGwEDCmLFbVI7T
         103bCSRVCtV76T0FCNVVUzjhx8uBTl3dY5Qi6Ho5G30FwgyW8sEmXx4gC/UAT8jPQa+C
         riWO9ww/uuHBx72DOGnbUQf0ZmoGf5NlLepea8jhW5UA+IQ/oPj7gBfx3FSl7hvbZlon
         GdEag1J7nHyu/3xmt+DYDIbNt33/M0obT1DfX3K5Ym0MfchGPpNCHQ9RfFmw37K7bVMF
         WNYIMnIsJrmWyIAzF8kELYwM9Xv1kmtsOqtAB9PKxdVK527ephhHsfZO32rjVGrS/D4v
         Onjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946582; x=1796551382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=SvBh1gHPP9a5Ljmoi5BjJ4sSQWLC4NMqQbas1EPbp5oT2Eigv4yiiceYYWWQsMtrE2
         dIUmhMcSqJVXSAN1g+EpY2CklRNpoSlhzTUhGzBHjCAFpk+O/vCP3i3uAliVWBRSsU0a
         qQLG3F8EPQ/NQswgKEEQXDxVqRHZPEv0l6ZaMXT4IUf+O6ChByvvKEAXP9w4RFEnRJgU
         2lScNtOkHL+5yPYqcFCOK9J0GIVuVPJwA5XY58M37uq1ibcw9jifk7UnkCcrCtskawLp
         C6hsRhLrWyT06LTGRNPHlwDGeT9Mnph7ek5uhE2kjc2ggMC32v97PlKL3yevPTrBLpGU
         MpFQ==
X-Forwarded-Encrypted: i=1; AL+hErGLF9o4nM8f4kIL4gTRnT3id0eUUtnULrVjQaxx/mXfs2dnlp8+iuvakoK2NJAKaSCHggZ3fFITUA6jC8AFx1Rk@vger.kernel.org
X-Gm-Message-State: APuU4Z+r6oa6al15vquOIew9xFRKfVIYVfhUKaHOoF/bMztIqbG5GQnN
	zaT/M/vfQd7KJsnQxf0PUo4746uzyjSWvxbMIpiB+TYT2nMWFtSk0y4C+ZsjuaNYiI0RfH6U0/g
	IPFNINwcuag6Ax8CnXYkKJ2YC/qJUJh880Q0BvQ0Odg==
X-Gm-Gg: AZFdTZdZC1XDJinIYjeRRwYRDJ0Otd2v7gxJaLckhdFlbTCxNunSIfHjcy0Rb4yDiuq
	s8+RXL668WuCu6jl/SNe7xmD2dC6f9gAZFZ+EA4ygfUOz84CQ8ioHgx7PY6EQZEkohBtE3XRCWa
	h6fLM+zfQTy562ycD2shYhUM6+Hx9Ex2I5eOHNEYjCgtuIq/C7VYarADRvpLCELNdGtbwzabcN+
	w/7uroIkwU5XDzpU1BAncMnmpUAqiWz7ANywSq4rjK9JIpNsMVmaMN7nIPTdKHAvl7MbAxxdu6D
	z1UIgLEQvd0qZFUyVJvnrflQr9DC06BOxiX7BPPdlaPcsD3zUYQW2WLt76gsUPNTEHlOZAxIWyE
	ZrxlYLAcD99G81ynvaD8uzYtsw7svVkx+lq2mBZQ3gLf243iEAGybIDM3Kti8lv2fKb2+wpNxPP
	0X1NjgO7jRY1C+hKE2s3AzQK3Ra5kuV06MS3EvjpnA
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net> <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Robert Nelson <robertcnelson@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu
