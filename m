Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835686;
	b=pJ5+1Qojkece6ma8Wd8fR4TNVspwcdHtJcXRVndBWsrf4fYhKuwlK2iDgtV5NFGcOB/p
	 VZtCs28irgIdQUahW+PkyBi1ZR7gYrYRJfAyrJqxdm8mKez8UZxL4Q/pvPHyQGj5DpDre
	 41Bp8EmlSCGj20jU3cS39yrNDtuJ526+/zryvz8VJ2xkr23jf91bIfHsJv5kILIcnxBzP
	 yVOJCyI1Z8s7vCahbd4ZYgSDbFhW63KxpdkFHGScmILjLjJc6a89wA/vIsuK0y0qwl3Kt
	 fHVo3u05OFF+zDoE3zu+cskJNj9oYbQIZAp1rB6lVVATKcM/0+L5ncircy85Cqcc4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ruzbs7UEFm+f31SjqczU0nT21Huplxpvb50PBmTuRzA=;
	b=UxPRioxQLFbP1uynN4Swf1o7giQdSMc/R6QA7Rpw2P8sxBPjM3+klAPetJgRHlei9gln
	 wL+/YjIzirkv1w8RSVOvhIiXP6qIRJlQuK4guka77qexqtQDpw4Cw60Zs2XIu4pwIxawb
	 2enkJyl3MpdZL+LrmZipn1Jhi/24SYeOb7+hyAxumdX8CtKEy8A7WI3fIAQe+x+aQR27Y
	 KW0DjlS6kns/R5IC3KMsMrmkGyLYxxdk6gGeXG4D4OYHEL64gHaNzF2wvZNAkeAh0nZq7
	 XQCG/9EbAIyaIYI8N+YRIdrJXe9I+9hTiUA1sa91l2ezQYn2Wkusodaw6oqrw+ftLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="OC/rzbbi";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C2C606A31D
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 17:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OC/rzbbi
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so740363a12.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 09:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796835685; x=1797440485; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ruzbs7UEFm+f31SjqczU0nT21Huplxpvb50PBmTuRzA=;
        b=OC/rzbbiW6u/AOlX3GC2fsxcnE7lLKVBrUr1Fthc4XAEY0AwE8QMVSRAtANOeKtRlf
         TmR36GULTSNhfDjo3DDpDyXKv0exFA6SdclvFoc6jWga0jpuggG7EzwtZB8U6qQVgL+m
         4CRKGrNR69N9fY8BAbBOT9PWFyzIYm9z8j+sL9e5eJhsJjAvZrCkAUF4gqYMuvrH4krw
         rzHObkXgXD2CevwxvIKJ8uGmvTFmqnXeuKT4FLZ1Vp0qteg92wEnAkSarvsOD9K/FGoU
         exoNDVZZzjxpRLQ7GI1GscB3QUI2GtGGBh5nDzVIRdYGEAo+XG05DE9TG0LjTz9N/3Lx
         TDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835685; x=1797440485;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruzbs7UEFm+f31SjqczU0nT21Huplxpvb50PBmTuRzA=;
        b=WsIMl6Hml8nggwCZ2igsB4U9vYrVIXS+2dPDjo6HoTlh6yQYsUsX9U9u5xlwPg3oGA
         mlLpv/8gnO5QF5ig3p8e3f2DT4RsBCjEhvHXuanTNkLbN26SNKfmnOnXO4M+iaTE3wTC
         xPyzJCLHepeEcJkNCbNUYAqo807fOKIgKvfhgwCKUHZmj2Ng0qLxyMHkakKQgfJbF797
         LJUkd81aoyDXBooN/aZTWU8QlEiieUQ6Lpz1QDin33y0rJssBPOENkzkpZqSi41yIsk7
         sW04t5/OWR2h2KxEkCHj5UD0NKVcNrBkTx0VNg35KvMBO0jpTOmdYUhr+KfTRUV9kuJM
         RbZA==
X-Forwarded-Encrypted: i=1; AL+hErFwialoF0eMXS/l2rjjcaeavIZxCiSVA5nvKd4XkwLFgqgrpIwZwAuRy1KOQOwEIR9uDPz898LITdWrKDq6MTr9@vger.kernel.org
X-Gm-Message-State: APuU4Z8umM+UojBQN8oI/5owM2uDbVIbBmL1HLJGJocM7BkmX+KPHRfr
	0CH/M/+yogVJADJ2zEoV4uSWLAmQe+fIVMzIWAPx8As1k1hm4YzoHmd9e2WrF1I2ccQ=
X-Gm-Gg: AZFdTZcvRN5DP5LNMnMU024fCi0Csfpc2+5pTCf6+7RC/hTChLZ7fCg+xbY+UFbg1Sy
	STTRQ0F0Sw74jSG+OOXjvdjjf1BGuefDZ8USuH2e1hzEh5v/RmcmdtTFKqGyxOJnuFJNXpuEuGi
	ER6wuvXkjD0Uar484an01C6cBsixWft5t4h7k1Iyk7+3a+5kQBdq+V0nC70KVbAgVaXS4t93Qb9
	kjYC+SbXr2Z1/KMUfxEPAHAoGKMjtDER4Rze9/+JVWgCa+qk/92aqMnpwBXuYljbZoHSx3DusJD
	FmAKtiqvZjEVCIsSd/raUWZfOnY+LhYB+DFOzpKcBAT65yhwyU0xxEu8QAin4sZ+7bTF1o2zgkP
	d+FKCAZIjh2ci/5U7wh4UXn/0JBDcBo39N1SfYXkqMfwRozkE9RjkW67chPUU1KNjbzWFIPCAN2
	nDXTKqQARdPunnTwbkiB1UtmHqDapSzemaJcV142FmxNQmsCl9pqDdt9/JAX2zvHuk5mXaLUdqh
	RPkHYAhNRsVArqhi5FNYbFeg1uI/M+2tlVM8yt+kBX06egpXdgaSu7Rhub5YvkYSZRvyKA7voTa
	WKkKwNjhfQXNKEJ3vx5EOCVirJ1QgLCuPk5/a53mMGtGwdAmtmA5
X-Received: by 2002:a05:6a20:1e42:b0:41c:92cc:f71 with SMTP id adf61e73a8af0-41c92cc3780mr2562829637.62.1796835685410;
        Wed, 09 Dec 2026 09:01:25 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm1843076a12.13.2026.12.09.09.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:01:24 -0800 (PST)
Date: Wed, 9 Dec 2026 11:01:22 -0600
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
Message-ID: <axmJYvlrn-k-vy3S@p14s>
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

I started reviewing this set.  Due to its size and my current workload, it will
take me several days.

Thanks,
Mathieu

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
