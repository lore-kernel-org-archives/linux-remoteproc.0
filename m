Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921028;
	b=4fRmJn1FxaEXmBVpnef6GWdOfXWZhcZ6aWuOJmZZiSWRyLL/Smhjmqv/5N9//uIq4CM5
	 vmOX8+zyNwSiys/Qeqn3cImMw9kyCiLZXPEmSD1VHwGTfAwcROx00QrXpwKgL0kUBvhx9
	 2ZWaDmuSKc4oe2CA1PkW1ZJKOZZoEzgynC6J8CDmYpnrGfw7euvvFx2R2aBt8cpIvGn7Q
	 N9c9EFDyN4zNN7VBv5vPpRLOQkI3bakJEiEiMEvGHRVquCyM4BO3qcotk7JOHTJLHSm1P
	 8O4G3V2VK72nheRx6KUyQkPWnGL/PaqmfW238fx8YquRscc1l46pIbdervv9rhZm4Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
	b=QdYfjx0sCqAmS4rmQAwg+4GYKUWF3bALe6R5lp5CX9Nm6KJ7GW18sVPDq9cmApsV628D
	 Tk5Q6t5LrU1Zh+Ru9RTKfTxoCAlG/S5HDJdVhyL4sVqzUMRAuelRBaej6doiHaWlhhJ5Q
	 5i/cZJXNfJ0+xjdLNwoRgpMH5XyNOgHl5EkQrVvw1mUNyrRVpMxwNiNewOqI2b7VsmYpW
	 cv6e1UHaBSa77tcDHgcIGhnj+3clVAvkvzU8wSWMrU+ppoKplRwQqo42nLmm8DY9W8Igf
	 gE5dnTFj+MWKXXQzeq3WDXSYGphVc7QJNwnwlP/YduKVcaH9bsGkBeHnOGt2+5Wx/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="WjF/J31+";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344E6606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 16:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WjF/J31+
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0426a65e0so14542845ad.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921026; x=1797525826; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=WjF/J31+t5Yas9An+mWF+mco6yrrVRflCex9uTah/018HUFptoJo0rh/GPYerffSn6
         pIwZZXoxNHlcbUPpmImw8TzZfz78S5x9ynqb1ZaEApsSC8+HPC70YUxlsliFh39BCVwH
         1naIC54A1hj9SKYmZ6G837JgUdw4qUFltIs0EjzjjitIWoj0t/Q+OdUB3r4U0QXcdZ2z
         pvudJP85ZdCAtZxMbGZ0THwENYPgRHfP39XvGhb6aETtfFDMEvmBwcBIzNsZ+QHObtlo
         17UCVxd3VcV/3Y+wXgUEj2SZKTx9irzqirsvLiPDKX5q4fUWqCh7m9+j81p2kA2BMpHH
         rFxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921026; x=1797525826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=25Opx/ceuZB+fawve7D9FBCKO7wkiBeG754+Bl+lMxDU3L2RhVOdW/qRYVUanJGjle
         H4oqSB7WI0N9W9wqSW7W+Cz1z65nzUB3/pD0Z7oHZNnhhk/NVVa1IetC7SgeAPk2aoKB
         FVccIMSpehEtg07SXcheFGR46wF+1oaI1mNxJHtYLC2RBPDrDL4UWba31eKOScQ3czkk
         +Hh2L1QRSZyPr1J9szAsEsZ9kdMufdt1JHok+1rvpv4rMO/xO392tAyGdb/xOrNTHqm+
         rfS30eVoBRi2n8BEjuWWjdVNguc2lK0h85DF+ycX50A0n6Hn/EgSZ+gJPQeuIzPFH1nm
         jI9w==
X-Forwarded-Encrypted: i=1; AL+hErEmi1khQtM5gA+c4yJ0f2UEBK0HYUbCHRkWZmAmIdJrTU+AhWRdfTNzk7s5W6Um0Q2z2MtjnXW9/h5nSbCKIEdo@vger.kernel.org
X-Gm-Message-State: AB4q+uGaV8b9WUJ+RjpjNXEDYT3yLL2X1gEJw2EP6+5Dqa7eq2kfScOG
	c9qzBsVwzKX8c8khRXdCoBKl9A1A5BocgiJTRw51sMOdXZqnSWnS4egCdoE3jbyouGQ=
X-Gm-Gg: AZFdTZdMCDOZui/SK59rH+xfhyiVYRO4L1MSwS47LeR8n6Dpq2k8PkCAZwgUq4rXckI
	19Gdaf70nhiwg/4kJdQzV2bOXotki13Am4YjMYV+AYUWvKAIKYsN526uhTnWDBsldZv+GX3sizv
	5jZGOAQ17yxhN5SZ1uM0sStJx2t3HITdOB3R0kvfcQlgK1lJ0ioBVnEYVkjGV455pMDibxOGMU7
	s8I8jRUPMo6OV7DFHv66EwHY4llzNXnSnE1I1bqaN6o5R6C6D19Diu0zbtswOhxLRVNfklPynAg
	DcvJSKeWHXzejNnqpZeGXAdJ7FRMhEWuAT3QAUAbFY4wLj0/y6a92JWhIGjEtHHzh67LAF7CvNV
	T3rF2s5092Hp70UcMdFJDba277fsizLm86yab8vJaQCqSvHvjzNm8DNHE5JgXovkQU5Rn8Jzbpa
	Am25kJwasEeiZRU5Iilw9t/gtwGoVvTR2ojilZq2ZcRQIkofILfj4X7TcaX8rxOk617pyjDO2oa
	fFN9+noPFaPMJOmGS3pqxlNIkU+8N53MpKLz5aH4tFaNz0RWOjVPg3aakgREjU/LgnFMBSRmS+O
	8e2fURUTbym3kX6NECv6M/I2hhePU8YN
X-Received: by 2002:a17:902:d48f:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f42c576c49mr64410805ad.67.1796921026254;
        Thu, 10 Dec 2026 08:43:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:92bb:9c44:398c:65a1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fc1fasm42681245ad.68.2026.12.10.08.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:43:45 -0800 (PST)
Date: Thu, 10 Dec 2026 10:43:42 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed
 firmware
Message-ID: <axrWvrAW_Gxg1t1D@p14s>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>

This set doesn't apply to rproc-next.


On Wed, Dec 02, 2026 at 03:48:16PM +0100, Arnaud Pouliquen wrote:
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
