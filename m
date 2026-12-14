Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257607;
	b=IegHRIMLE9EsI7rN1JaMNrc92yO6L6OAQ1sVP+6rSWFUD5EO4SswjWihStkqDWQ2y6DW
	 BS/hoHHwl8iZCLIItS1aG02ed8+YlyIPH4FzI3TfHFj5W2XktIVIOKXHjDWRWfSp/rg42
	 VZ3f0US11hE/H9OnJtyM06Hj/8afa/sIs1RyUS8YzuO5tZwNzh2WYUayZm9oJSzzsePLC
	 SgbitfstRMxZuV9shSuJtGZY9++BCez321cxQ+AHB+L4GtAtJ/UyVEPAuoqAoVh+L93eZ
	 C98q7MVmuxB4cBTS7K/Y+mdyh8408DuiS2NOjiNOr3jgYbymZD0k7kkO85CK6ln1KQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257607;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=Ewf0osLvGZfb3Y3zpjn1Bql10uRewagIIScu/3jycf0=;
	b=O8JgQCPasp6fUICWPgZsDv9ufTi6sR4/YvvtvPcE/bs7EX9C5jsg4Wc68O+ClQXs630h
	 EGQu1vYfTwjojMC+kcaW4EaUWREC0KVKRaQpiJpjUorB85WwP5zfSQbo+5pmbRr7dQ56C
	 Ug/G6Xer1ZzC/b7LWX/xGlN10RdaAaW9C1Oz5WzDPAA1eNXCzda+0a94QuU5qEql2Ro1+
	 lx2hbKoIlp9xsP1nHeE5S+/ucZrRc7XQXuUPpW+rT5CL/Ka2ifS5WxVvYWFdKCz7Sj6Bo
	 edpciyZ5fmhaaczi6bM4BvSZsKyXtR526+ljST8fPl5lFz/97BihJ/57MK4rmArVa3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXO55QSl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7769606A339;
	Mon, 14 Dec 2026 14:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXO55QSl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673281F0156D;
	Mon, 14 Dec 2026 14:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257606;
	bh=Ewf0osLvGZfb3Y3zpjn1Bql10uRewagIIScu/3jycf0=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=gXO55QSlkZdrp12eyyA7NXy8B4sQ5hUjDfJWW6AX2kdVmgehpfu2Cyc3ALfR8ZDfI
	 G73LS5L0J0ih8bGlxmRfnK1wkHOZeOj5E4mMJzYH3z+TPRgNmgTW60O/QO3qizXt0T
	 BZH+OGEEjzrQXrQ8xmUhpnAB1mV/Yq5eJHGxwqEcu0u7dqsQWNkN2TMuTQooA2utV3
	 WhbiD9xjmLLxDAs/B9d1RZj/zE/Q5eRi4tt/jwefw2htA6+MRiNIs9hpAWXvphDrnq
	 o63nIEfuRxDcMOBu2RPFGuYECpbCqih4mcAnpI6cerD9lCVtpS+gMw86YDEgKKEY7U
	 BVSU9ar+FCp1Q==
Date: Mon, 14 Dec 2026 08:13:25 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org, 
 Manivannan Sadhasivam <mani@kernel.org>, devicetree@vger.kernel.org, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, linux-remoteproc@vger.kernel.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
In-Reply-To: <20261214-camano-remoteproc-v1-2-baa2d65934cd@inferno0230.in>
References: <20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in>
 <20261214-camano-remoteproc-v1-2-baa2d65934cd@inferno0230.in>
Message-Id: <179725751064.3772537.14119239714800867060.robh@kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: remoteproc: qcom,milos-pas: Add
 Camano CDSP, MPSS and WPSS


On Mon, 14 Dec 2026 09:17:10 +0000, Aditya Choudhury wrote:
> Document the CDSP, MPSS and WPSS Peripheral Authentication Services on
> the Qualcomm Camano SoC.
> 
> The MPSS and WPSS are fully compatible with the ones on Milos, so use
> those as fallback. The CDSP uses the MXC power domain instead of MX, so it
> gets its own compatible.
> 
> Switch the allOf blocks from enum: to contains: so the constraints also
> apply to the fallback form.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../bindings/remoteproc/qcom,milos-pas.yaml        | 57 +++++++++++++++++-----
>  1 file changed, 44 insertions(+), 13 deletions(-)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/interconnect/qcom,camano-rpmh.example.dts:18:18: fatal error: dt-bindings/clock/qcom,camano-gcc.h: No such file or directory
   18 |         #include <dt-bindings/clock/qcom,camano-gcc.h>
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [scripts/Makefile.dtbs:138: Documentation/devicetree/bindings/interconnect/qcom,camano-rpmh.example.dtb] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1711: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261214-camano-remoteproc-v1-2-baa2d65934cd@inferno0230.in

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

