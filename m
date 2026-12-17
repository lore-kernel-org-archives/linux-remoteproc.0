Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520989;
	b=xILNKc50R5vqmml0tKAFCh9Q5uPalDr637nDBiVll1P0HY3erOW3QXzMXli/jpSiV/XJ
	 /+MusN+GtyAdomk2Ulm5jAVza9Ny/Rv3LiXfP8SniafLoHocNcyLdBBbxOh5vNC1W/Dm3
	 9gqxOqDJjR6P4UBfwUGk8rVmIKgIDHAphlx6Zco+V5kXeoA1fIlXdPHJce/H7denr70La
	 DWEJAQj9/j3SSfHOf8n0Dg5ENtSqIA48WmpigLjf5uzn2/ImuaA6ZVJECHOFupE4BDgbI
	 +4/g0bMZ4X7apV8HqTsTYA1NbudBPUEO5yQ1dSxZZrd+3LvryAuulDYjtPcUKXlOkfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
	b=2URVIzi9IU9klCg1FM7E9oDbHpsJnFao5VOqB9WhcoXC+EFvQzpkTXlEFDqi6wyQKwkZ
	 lgOgP3AjfXyxgToFG2XDmakaaKgmyZSrN7KyNWajHc1nCI5t1iYU/snOjdLXIgcWr91IA
	 HWq02eEkfTICdYkFG2A0kd8FiQHSbZgRQNR8NaetIBTyR+r48AoGtm8G6aAOaN89V4ixA
	 EREB7T8y9y+a1QwaMqAGd1MlLeNL/nI1Rle/R1sEmd04eTqeq9ftKfYNwAX9Gaui38NOx
	 PbSVh+aRTqsk/Cz32ydGdS9dbZSTDI0uo10ZSiBrEuIZBsVQtuAkG5VvffcG8bZV55w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3vW8HSU;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BBB606A333
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 15:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BBB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3vW8HSU
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f554371927so2839925ad.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 07:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797520987; x=1798125787; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
        b=c3vW8HSUoyo22cZLv7UfX2BQIxui3ju2nT7xb6WuyKYX3/wgFfSKh4IdQPIGS+5VGp
         YuhntnWXhn9mzSz0w/O5cY0oTVboxMTl/tPMXT2K6guf9HjwO11OGGsdN/T4JCMRtwuH
         WViIZoqjPRskELd7A2l3zuAbTpE9nxgcXRhNKpHI5hexZ3WkFk/4RLjJvg7d0YDMriMr
         F14RMvj6JjGkdkv8gzlWvbnlMalL7DVlEKY6OdTpHCbVfeTr36kYs4dr2e6RUELXrt6D
         NVHbHytm7aEvcMsJMV7HTPL8x7rgIsufgkgSHScqJ5o0RQ2xhfimDDkmWTIuvXIPko38
         fS/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520987; x=1798125787;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsLJGSTH2eMGkOP96wOvIjwd2lVxdtDFJnguVJA2wfY=;
        b=MvrDDSQSfSXlUVIMItM+Y0Wx7IxLRgSQJTsjnCvha1vjJ9ErtYQ1n+Cd9EL3zj2BSc
         vNpTvLOt4HeS5BLkpW943Rfq1jFxx3XIaO2kLxhMs9W1e0K6cL7pzulbMEFNh26GYUBc
         hElHTVqFxzavjkGyHyhtpf0Ecgxn/FKwcVchrcUS6DAltS3aZxmU3RxUoqAiAjcDbWsz
         rNcTuVcm1x/6dWw8otZ9wRePCIXh+atSLxjvIhTEo1gMXsAnala6tkyFS76+Mt0SdO6D
         hUFC8ez3MTRReLDl55ehnczkVfApzR+LAiExKKIT5jDdya6Vu1IpIZHnS3LeubcnMQXU
         OQqw==
X-Forwarded-Encrypted: i=1; AL+hErFIQziFgC0SRjlKwhXEgW3yxef7n7ctEN37NBDPHEGAgdvpo/Z6RGP580ahgpzupIZyBogFQju94fSe+oXYg9p4@vger.kernel.org
X-Gm-Message-State: AB4q+uE9ZQZGy9160tvhYljAvDz+QWm7TQ4us0noakUVs4Chm/cr2UYp
	IJLvnbImtlSh/N+wJBdXP/R1GdkQLiZsSCV1C0XghJfTbhOijtuyM1aAV8c47YvKGmE=
X-Gm-Gg: AZFdTZeqcA2C5rv90KhjeiUv/u3T89zxsR43BfqkSuklhrADwqYr4cE6221gQMMGZSK
	1B7Mu7mJYrTx6IF6w609Z4a8+8stXBxtMksy3oBPopGUJRlOv8YmmV1FjthWiJJfOlJ6+fcNJjK
	IhKE5S554Fngs0XvySLu97vqsYwwP3tctvKqj0VLTfo7qXJg+zwPo8PYdGOuBk0pq4ri8jlZFC9
	Q/2004seGVbgaAbEw3Jim+7CVmw3Xxa+boCQvhO3BHFQz1S+5a01orqjDixPcX5ZtZ7UUbWTR73
	Znr6gKDmdkann6D6JzVFdPhAm2Ooso0iSd5mCYmcBK2jwK/VHmg57HWqEb9tRTlNfjVG3L1QkrU
	PsmkI8s0bKtPMov+BbytS1V/dmj2Nl+VojijF5N6UVDy8ctUkzHand8NpnAOlm06V46B2VaYaVG
	GfD61lij4SgDvneYtYePYBAAQ1uEUINr6K2ff5902J6B0DfcvL4i7JauCOLGo0mPw1pJBGUpDj4
	TGRUnKZvG+w0cTebQegX2MlvFsdFQj0v/a4R0hAeiFLTmjTNPP22ghxTzcL0GkX9u4R1XsBrIvm
	qWHyB93GZHAnudr9NGc6fr2W9aiDeQgkonjUskm/WpeeMw/afp+Jig==
X-Received: by 2002:a17:902:c94a:b0:2f3:e277:448c with SMTP id d9443c01a7336-2f548eb7122mr15226795ad.35.1797520987463;
        Thu, 17 Dec 2026 07:23:07 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm85498905ad.31.2026.12.17.07.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:23:07 -0800 (PST)
Date: Thu, 17 Dec 2026 09:23:05 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Hari Nagalla <hnagalla@ti.com>
Cc: devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andersson@kernel.org
Subject: Re: [PATCH] dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x
 Single-CPU mode requirements
Message-ID: <ayP-WXG7yxqJPwUo@p14s>
References: <20261207091133.2114692-1-hnagalla@ti.com>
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
In-Reply-To: <20261207091133.2114692-1-hnagalla@ti.com>

On Mon, Dec 07, 2026 at 03:11:33AM -0600, Hari Nagalla wrote:
> Improve documentation clarity for the mboxes and memory-region properties
> by explicitly mentioning AM64x Single-CPU mode in R5F Core0 configuration.
> 
> The updated comment specifies that these properties are mandatory for R5F
> Core0 in LockStep, Split, and Single-CPU modes, while for R5F Core1 they
> are only mandatory in Split mode and unused in LockStep and single-CPU modes.
> 
> Signed-off-by: Hari Nagalla <hnagalla@ti.com>
> ---
>  .../devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml    | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

Applied.

Thanks,
Mathieu

> 
> diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> index 14e6b2f817b3..49012e50ab2c 100644
> --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
> @@ -140,9 +140,10 @@ patternProperties:
>            Should contain the name of the default firmware image
>            file located on the firmware search path
>  
> -# The following properties are mandatory for R5F Core0 in both LockStep and Split
> -# modes, and are mandatory for R5F Core1 _only_ in Split mode. They are unused for
> -# R5F Core1 in LockStep mode:
> +# The mboxes and memory-region properties are mandatory for R5F Core0 in LockStep,
> +# Split, and Single-CPU modes. The mboxes and memory-region properties are mandatory
> +# for R5F Core1 _only_ in Split mode. They are unused for R5F Core1 in LockStep and
> +# single-CPU mode.
>  
>        mboxes:
>          description: |
> -- 
> 2.34.1
> 
