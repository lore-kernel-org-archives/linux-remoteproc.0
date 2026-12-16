Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432481;
	b=Na+VuUuW2T1miCGhhriDW1cfQl+4wedNZ9B4vovt0UZmLThiLgkm17GyE6s2nP2CLzJe
	 wXg2msgDFKcXf/uT5UmWDJn4JI/U9cs33OYi1W3y/oLl0fBKNOq9oOADcbUTy0BcM6bK4
	 tsmPrrVJmvuIbA/3SBTBmqFPIww1Il5LYPMt7ZeUMvKjHamiUkvDbIYRHdmNU9zLAbmot
	 hGx/MfDAbSF+QUyl5I9TTTByy18W8j/qFMqojSTeisqVZ5Av6FwYPmZn0o4qyyndd/SOL
	 uD+6dlDTwX3jD61z3adKd/5QxUotVCzJJb+mZ2bgMYrqxhq/tCPq4eJIbpJSWJ7lU6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
	b=ad/wuIqVCJBnL/+QloKUU0oChzbrTze/mT2l7ZuwqIJsiGNMYwwZXkUxpYPwRujVl6ke
	 sYXZDt8wunZOryTCaFxoEge4nx5yKEarQ36I86lO+jmWnWkue86OcEUNrl9qB79oRqh/x
	 3nrT+jzx18aqWlQy158CIeC5o26IISbtzLL5IS3iEhIC899ZiVmz6c19Wd2ToyHAPn4Yc
	 jRIuqnJz8W5cvhLZD9Ufxv8Fel6TmjDncTIVDLOeiI4l18K14H/H880wUd2uslMXFR56L
	 BmSdxUYbbgyL9vDCJEno3sODTjvdk6TqdgT9yHsnWVU546cZbIri4s9gLXG6Kh/TpyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Y11/J1/3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750FD606A320
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 750FD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y11/J1/3
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4efdc8c20so16811867b3.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 06:48:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432479; cv=none;
        d=google.com; s=arc-20260327;
        b=Gj60fQ2qB1YToLIcRHGsEdJwRUA2l9BfgoC0Dtot0fsLvjWLbQD15wvWhfxtuqbYqk
         0vvXKCuLBNGkZ5Pi4fNvCv71A2i38vWtZ0XtaBFchzObBkbJTQ4zlfNx6taEVLPjFJ6B
         S60PZNrY1GzqfNiGt7TO2/QqeDjW/gUrXWscTQH1OMka3IHLaUnMZ/JsEx8X0Oz0ghwW
         JTxFmat/BvoN1rKiPFhFxohftLGIoFvBEIOzZ8TIdmJBJP8+4aUUt+E9l/ngq51o3W+M
         muCJNdc2qSLddhVL+/U5Ynyeq6yXLgmkb+rpVuQ0ecel9OGfldwuKVOPnIVbPB22GAxp
         hgew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        fh=fM1U/bjSWkCKAxfkq6JeCYyeYr8aFNAI709RUfBg2ng=;
        b=TC+Kg35WLk2cGA1b3ui7uCs/yGCEU8brRhkycNsgnOIHj44lbtmkH9otIWiKRUf+Tk
         4JfRIQVAFjeMIR/l+HBBS31vIvHI/MwKXYsEZr1n588LoLLX5iwEJBSUYGSbxt3vxYcC
         nl8GNfMWB7JY8LpOJXWxLVzurtDUVHJiCfFm/QuQ/0QO1VTH4vE1epNSdjUhSBdyyIML
         gL+uF7dwVt3xMdUDmpW9imZKWU+osJL4mVGvjgxtN9Pcwqcv2MisLlB+RQhuUeltssPi
         om4NMqyTVvPuRh2afApMkjEzBCEE6PM5T4OdYrkpTsEdJ1SSdmwGz4wAl1x989gWSFop
         +l1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797432479; x=1798037279; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=Y11/J1/38htwynemGcH3BdNh7bqMlha2mr+cbFxlPA25yd+eIkUdEhHunvTq43gm1m
         rMTkdNF5175oOEVlNzRiuYh/rW2NR6MqnG7OOl7ccTu0YghlgfK24aAnC/wT5ryQ5e2P
         PdxoWntS7p8n0c1CIz/Nxuje0tlX7fmoxFXkHzkhcW+uiRCg0MyOuJCDljLxvIECiTxA
         86IugdNkgyIXwO4tpSjAmqOUIHj5gXXzox9c6J+3J1Xa7zsRqpb7UY5P0U/IzG6SX+gg
         XI7UfZdqbjwJpC7JEamOUGJbq7VdeuzywR6EcnXbQ7aeEh/5xDf/e34OAaPqmNEUFcse
         42Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432479; x=1798037279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=Lz9dxplqTUjl+JBMDhCwvKL0VZpfHs7rq6ZMVDAyiQescSO9lYSPXMhjFOBpiUN9CU
         2IBDZAOjkhyzSIZJi9nMqaBFIysUxRxfMafVOHpp/6yYUVWniGdJbFOZEyF2+FMaIk2o
         nfcRh/d/EgMc1oLkXLSbOzuReHjHByI4CGKktbHPG/6qMV4sqSNBWmuE0INtJ/tOdit6
         f9VySyuJsirsCC30ayYCm4ainAeFUq8Hm+X9xkCod4X2vODiXdlWc+NF3gzdERp+NGE1
         h05IOrJ5ixFmaaTeZ7yAH/pbVeA5tazKYseCwpP9C5zGDjuROm8sGb/0o8CvxLskQSdW
         RJfA==
X-Forwarded-Encrypted: i=1; AL+hErGgWbkp/DBG7RVxN08W/MV3FzMvHZ9MQspAEBoAfOUoT1t72AxkCT3w+1Z0Or5Lug4IDamv0IQLvTvezoJR8gff@vger.kernel.org
X-Gm-Message-State: AB4q+uE92MUVFIMhjAsRbdwylrhibGFH+72jSjTv1lIO44v9z04fDoxw
	swXZp5dsLYJ4yJ6L6xY3DUU2Me1MqHZLWITdBnlCJI2HI+bdQXxCPTVPQdV8Ifac+41G5vwrO9m
	EtfK9jnw4T7nN4xZtO9mOkWQeCwnA+W9yvHQm7/mwLw==
X-Gm-Gg: AZFdTZc6Bx41+eiSXegy/hx+lWicG05DGTKEyoHvhvl0J0vNsOOO79D5BhyeAWOKo7U
	4FY2Vc4+Iv5JlU4kBgzZZ+qOSIomwSArOqUWXWcaDDt0EUK62e3sxxOVsz+tpq059fJmL3XLdSg
	d2zJNNJk0ZFdu3KCOjm+Vb3uAP53CQqAEwlw5xLm5KRh0d80nWNvPWDNhGis5G8tUxMyds1o6eH
	3aOkxLM5ur6w01pzeEu9Xxd2sHQNbCRWz+tOZx/0nkhqCNfDuUZiiM1XThwb6vnKju7id37W6bj
	ZiEHxX5X4HVGJ5TtN0gAvQx0Cw4ioxGDJG3bw0gYso05uSMCi0ejSj1jrUY8MRy+nP3sxrBrCE3
	3BlzncxStIcmasnfaFnTGnGUJqDcu938bYBg7snF4nXGvxycM/j+MGKuAGmknrxdjx4sO7Z9aL2
	99DbQklitzGWsGulKz
X-Received: by 2002:a05:690c:6602:b0:8b4:c9f5:522a with SMTP id
 00721157ae682-8b7bf25104cmr11641397b3.22.1797432479144; Wed, 16 Dec 2026
 06:47:59 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 16 Dec 2026 08:47:47 -0600
X-Gm-Features: Aa3M54r84s5k53U1EBg8Uu1GUvH6UT6xuE8lYxtKafw3RpMN0bAEC7Y6cRB0t7g
Message-ID: <CANLsYkx4KQyuW7G7qN0qRZjPTXTJpvNzXUAAk8aSTE57ikJX4w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Although your work is currently second in my queue, I likely won't
have time to review it before the holiday break.  As such, it won't be
until January before I get to it.

Regards,
Mathieu

On Tue, 15 Dec 2026 at 21:37, Prasanth Kumar Padarthi
<prasanth.padarthi10@gmail.com> wrote:
>
> The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
> (SSP) that can run fault-isolated OpenBMC offload workloads alongside
> the Cortex-A7. This RFC series introduces the Devicetree binding,
> remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
> the SSP.
>
> The SWVIC mailbox controller has been split out and submitted
> separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
> which this series builds on.
>
> This series remains RFC because firmware loading and start are still
> gated pending two hardware clarifications from ASPEED:
> 1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
>    reset / clearing enable), is a bounded settling delay (such as 1 ms)
>    sufficient to guarantee in-flight SSP DDR transactions have completed
>    or been canceled before Linux overwrites the DDR window, or is there
>    a status bit to poll?
> 2. Does the SSP have a separate SCU clock gate that Linux should manage
>    via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
>    currently exports no SSP-specific clock or reset IDs.)
>
> Changes since RFC v1:
> - Split the SWVIC mailbox binding and driver into a separate non-RFC
>   series.
> - Reordered standard properties before aspeed,scu and added a complete
>   example to aspeed,ast2600-ssp.yaml.
> - Cleaned up driver headers, Kconfig wording, and probe validation.
>
> Validation (Linux 7.4-rc6 base):
> - ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
> - aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
> - scripts/checkpatch.pl --strict reported zero errors.
> - A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
>   boot and bidirectional SWVIC doorbells using a cooperative-stop test
>   firmware.
>
> AI assistance was used for driver revisions and patch text. Hardware
> tests were run by the submitter.
>
> Prasanth Kumar Padarthi (3):
>   dt-bindings: remoteproc: Add ASPEED AST2600 SSP
>   remoteproc: Add ASPEED AST2600 SSP driver
>   ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
>
>  .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
>  arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
>  drivers/remoteproc/Kconfig                    |  14 ++
>  drivers/remoteproc/Makefile                   |   1 +
>  drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
>  5 files changed, 304 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
>  create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
>
>
> base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
> --
> 2.47.3
>
