Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225025;
	b=pvbqK6dFYIMPV4DcpJ8Xayr8IE5PkxGMNdd9t3YwcSWyS1ijU5rdJE8Y0efwD7s5F7X7
	 ckF/AKKdw6r+NZRnkZ1tyO7bmPq2WqlQYbjImW6dxpGmCa3aOM7FOq8I8Sv0Lb2MZ8Ksv
	 xPFhumYykUBvhEFBTB6p7aigiKLg8jXss/D0SGT1EEJ5kNmBJm35zV3Jp6caDx9xJeXXr
	 HPoMVoq7QkZO7DRsocaYHnzyKGPTNnTe+flOHpqbZ8xPYrBfuhcIQP3JPWHxXMafTnhDQ
	 YlADi1VwlIE2GNO1RgY1Oetjf8DqtzNHA7FWbDOjgTvCB2/kBIsEFp6slgKwHNGTxRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
	b=wfBHvTpKrx+CiDSP2K95YNeIHt8bzpB+Zqrh6fBqcUJH89gYU9l5get74L/CwKwzagLl
	 dZTsuzjLNTPSLEF7McQoMpvhQajRzs0wEtVns4q54Ud1zZVR4ubu3Qg96eHex51VJN/Jj
	 Mf8gdB6YoTyKK3B3840FCRORSrvBuiBnCAch8fGAXO6shSLrXnZXXlhsrHwHTAh+35xuw
	 e16DgyPcLVtnIzd/+eQ6mswEtwKP0TvmKN2GviGLhDgMQ0Z6qZHI/3nmMsjqdNEvgfoKb
	 6rJ/pUj5XapsKV4Pp6wrqgPw2FIasv1hemLfHg/Di2eYrOl1tTydCDuhxeD3zcIVmAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="XpFp/jaH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1365C606A31A
	for <linux-remoteproc@vger.kernel.org>; Wed,  2 Dec 2026 15:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1365C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XpFp/jaH
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b503e2a87bso140689517b3.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 07:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225024; cv=none;
        d=google.com; s=arc-20260327;
        b=NoWSZzIQYAXl44+y0e8zkP1VR3fwWL/LVcGO+SqWc9aRXZpYhRmo8p+cR5QikM3ale
         DsdLgC+/fF9pkRievXZLA0jdsgwyFhqVpYKthOdxMVFivha9fOH0yi6ZntEpVEM33h8C
         fJr23gqQ3+8P5QPeEHdys2t6AHfLKO1lyDwOB8B0pFYhXYDhlEO/iz5bNYgM+Z/9cR3M
         Vpvd6C0W/F5HyYEGJ+ZuAx4sTrKVtJ9tbk+/EyDE2TF/SNeRcsmTTZGpHZ9ID/OflNX2
         pxK7G4h5gKxjkZmhv+aL7JyKf7BnVetGXv6R4z4CJJlaQLR1GOka5Xs8/NSgKjdF9rIQ
         cmTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        fh=BnoTVx2c4jjoUjvQShu7hwa9x2jNU8tX0Jl2yAe6S04=;
        b=snn+mJ3rrEOGTPVjeSETOyQyDHlemTR4XQxKtsoQN8TR3D/ZOAylDJwCyWWKTjSQcu
         ZLWlguEC/dia+qJP5qaTFmamcgjLzjo153vCpQIkSmEkGukTI/8z+zFNJOYBNJS2A4pN
         U+nc+/wl5TtXzJjOlUKwsofRP4yYvryv7To86B/u/gdQ/M+D0iy+iz/pjqHU206ovldg
         2n6dP1VI0NhNwAwF0own67zlryvAvFoA1ZXBONSGtldtlxvG/U3VIwwIOUJU8+Opt60g
         9uMXgJ+D08KizOuZAY4QigFu0cTVaMCVKdxxqN8sNiVIMVdWYXUHl+YEwsoKtwcv4jh8
         N9hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796225024; x=1796829824; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=XpFp/jaHxzl0IMbwcMupIpgk3g36vZJnJW/J5oTvcy2LsF1ManMVqnoskGSZinMD3S
         9kezzYCm0JJD6vPDaVbEvBZvoeDOqrK8nChPwNFKZ0V1A4j2LoFUdgeKXKKkgqFIaTE7
         m0h/thr332+iwmcf18WBhlw7Dv4JZ4vdTogVIDVCOW8MIUmKPKWxwzCHMNYAyn5gtcK4
         NutM7ZUCfXIpTg4C0/sVLG8wC3LTL7D+Lsfxn0uq5Q/HAGAQs1sEPwQrmSEWfO7jR0Zv
         f2AUTiO+Cfjg9jb2Oq/t9nTBT/j/fW26kkjsaiqFHY541yjxdCrew1vUCH48VTEpb3EW
         5fkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225024; x=1796829824;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=CG+8Lc1qZqNzqnJUDU7LMROTFXESuJN+QQdfGNggBT7358TsXHDSQLCIMiJdnqz8OB
         TRjW4tehUHm736eC0DdiVfgu/bp6nVWlcaxeJIVKJaeXy9Cl8QjCV6yoYDOWXZaM5040
         vC+nSjR6MNyYJafHlkcQmA5EvnUDUWuNK9H078DocArgUvgjVHsmj/Q2NVdUQxkvBi6I
         5BGM2bXclS5lQJSmECpT3NdxTt603rYeuFp/BKUnmEqtV+ddHxcz3Q9WXORlUDG/wk8K
         OtF31yksOrXII1xDfxUhn+C1w6ALVNNZW3bO/q4sR3srk3NLFygCX9maIsmuwV2KV4KT
         Vstg==
X-Forwarded-Encrypted: i=1; AL+hErGfwxTJBap/QOI7/rX48KCJypV7Xw3UlSznxUCSVNCXOKWAEBEovf+NJD1zzublevE9UkILqj315a1zCx2Jx6uZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/3bzTRwo9AjoonfWQM31sBIUpPK7x7QVkyZua2CzwHLv/eA2Ux
	n96MPAVlyutsuT1FTlt/LBZcZXq7TmYsERk+hWiYckpuZRTcK4bRGrCAlaCERA8FzpK/IBwAH6k
	QD/r66nsaROOomS7PFqWYMCM7JYSGiVbr/43CucfQ5w==
X-Gm-Gg: AZFdTZdWWAnl/fz9L7qvFfnB4fd9nY2yTNCbS76dYKJhBpb2zBcb0+//U8s8Cz5a0+I
	SnM9QKBFAChLGLKXYHEKPFG6hTK+MrSNxWWA/z8wxTkK4c3cRoiUisgUv55qvVfc8ityRAPt7D1
	uFQ75DzbKTsuxC2p0YRVQuAsRPNDI7LpB1kZljyu71O04NWomz7EuZ1kN3ruxvdSLo/6vQqsPuV
	al28ghX/YbHu9S9wzKHxKb6O44dWR2R5OcA05goOFkUx4tLeK9Sgjukof7RA3O8l9n43mejlcT2
	A9dVl26+f8Zl21M6+m+1bfCYvYNOFMhtaYTcfDFlTzttkZaJvP5W48+vTwBu5XreUfUHu89D8ct
	leT+QuZVYtwDOR/sR22TGUkKZBgycJGyONqr3Sn8MUau30Db1gXCG2hN3MXxGL4EPKcoJ8yM=
X-Received: by 2002:a05:690c:6609:b0:8b0:eb93:fba1 with SMTP id
 00721157ae682-8b5204db372mr201202057b3.47.1796225023851; Wed, 02 Dec 2026
 07:23:43 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 2 Dec 2026 09:23:32 -0600
X-Gm-Features: Aa3M54pl5wmAzgOL2Aw901Ik0WhLj-AxywZvcpqu4ptluX4dlM58xzTdPNWHxRY
Message-ID: <CANLsYky+1ucU0yS5217hHD2Xiugjg4sc4jy=NdDsWM5fLVx73Q@mail.gmail.com>
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed firmware
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Fabien Dessenne <fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
Content-Type: text/plain; charset="UTF-8"

Thank you for resending that.  It is now in my queue and will get reviewed.

On Wed, 2 Dec 2026 at 08:48, Arnaud Pouliquen
<arnaud.pouliquen@foss.st.com> wrote:
>
> Main updates from version V22[1]:
> --------------------------------
>
> This version drops the devicetree node describing the OP-TEE remoteproc
> Trusted Application (remoteproc-tee.yaml and its
> "80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
> Application is a firmware service, discovered on the TEE bus by its
> UUID, so it does not need to be described in the devicetree.
>
> The st,rproc-tee property now references the OP-TEE firmware node
> itself, followed by the remote processor identifier assigned by the
> secure firmware.
>
> The mode is selected per remote processor: a remote processor without
> st,rproc-tee is still controlled directly by Linux, so both modes can
> coexist on a platform with several coprocessors (stm32mp2x).
>
> As a consequence, this version:
> - drops "dt-bindings: firmware: Add TEE remoteproc service binding";
> - updates st,stm32-rproc.yaml: st,rproc-tee references the
>   linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
>   example no longer defines a firmware node;
> - updates remoteproc_tee.c: the TEE client device no longer gets a DT
>   node, and rproc_tee_register() checks that the phandle targets a
>   linaro,optee-tz node.
>
> It also addresses Sashiko review findings on v22:
> - remoteproc_tee: fix a deadlock between rproc_tee_register() and the
>   auto-boot work, make the teardown paths uninterruptible, always call
>   rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
>   backend while remote processors are registered, and validate the
>   resource table address and size returned by the TEE;
> - remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
>   errors when OPTEE is built as a module;
> - rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
>   LPAE;
> - stm32_rproc: parse st,rproc-tee once, fail instead of deferring
>   forever when the OP-TEE node is disabled, and keep the original
>   remove ordering.
>
> More details are available in each patch commit message.
>
> Main updates from version V21[2]:
> --------------------------------
> This version removes the st,stm32mp1-m4-tee compatibility string,
> which no longer seems to be accepted by the Devicetree maintainers.
> As a consequence, the stm32-rproc-tee driver, introduced to simplify
> the code, is removed. The STM32 integration reuses the existing
> stm32_rproc driver implemented in V19.
>
> Main updates from version V20[3]:
> --------------------------------
> To address Rob's concern on v20 concerning resource declaration under
> the tee node, the child-parent hierarchy was replaced by a phandle.
>
> Main updates from version V19[4]:
> --------------------------------
> Introduction of a dedicated stm32_rproc_tee.c driver and of the
> remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
> since).
>
> [1] https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/
> [2] https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/
> [3] https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/
> [4] https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/
>
> Tested-on:
> ---------
> commit b6a9fa34ce41 ("Linux 7.4-rc4"), STM32MP157C-DK2 with an OP-TEE
> build providing the remoteproc Trusted Application.
>
> Description of the feature:
> --------------------------
> This series proposes the implementation of a remoteproc tee driver to
> communicate with a TEE trusted application responsible for authenticating
> and loading the remoteproc firmware image in an Arm secure context.
>
> 1) Principle:
>
> The remoteproc tee driver provides services to communicate with the OP-TEE
> trusted application running on the Trusted Execution Context (TEE).
> The trusted application in TEE manages the remote processor lifecycle:
>
> - authenticating and loading firmware images,
> - isolating and securing the remote processor memories,
> - supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
> - managing the start and stop of the firmware by the TEE.
>
> 2) Format of the signed image:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57
>
> 3) OP-TEE trusted application API:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h
>
> 4) OP-TEE signature script
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py
>
> Example of usage:
> sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem
>
> 5) Impact on User space Application
>
> No sysfs impact. The user only needs to provide the signed firmware image
> instead of the ELF image.
>
> For more information about the implementation, a presentation is available here
> (note that the format of the signed image has evolved between the presentation
> and the integration in OP-TEE).
>
> https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds
>
> ---
> Arnaud Pouliquen (6):
>       dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
>       remoteproc: core: Introduce rproc_pa_to_va helper
>       remoteproc: Introduce optional release_fw operation
>       remoteproc: Add TEE support
>       remoteproc: stm32: Create sub-functions to request shutdown and release
>       remoteproc: stm32: add OP-TEE backend support
>
>  .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
>  drivers/remoteproc/Kconfig                         |  11 +
>  drivers/remoteproc/Makefile                        |   1 +
>  drivers/remoteproc/remoteproc_core.c               |  56 ++
>  drivers/remoteproc/remoteproc_internal.h           |   6 +
>  drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
>  drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
>  include/linux/remoteproc.h                         |   6 +
>  include/linux/remoteproc_tee.h                     |  88 +++
>  9 files changed, 1153 insertions(+), 90 deletions(-)
> ---
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281
>
> Best regards,
> --
> Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>
