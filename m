Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988695;
	b=eJL+4NFjrUTGEe0yxRtxhY8F23WO/Duy3V4adE2K3ft1bvcWPmiEHpwlB4cdtC1rQdYB
	 br7nFxw3ZtSSMgVJ5ERqFPMkYvqJ+oq8nmbQlSPpGnr8drhBpTuIjncozyTvuMHvWiUcY
	 o/ksD0P6hdnf/s5RL+WVyF1GRfe8EIp6kVuCk9YnMeDkuavbY0793S0ejvNbTIDA7PLrR
	 M0jomgIkJRRIvlkNh3Uhdek6Xuo+E/VnnB1xh0uJFL2KlYqtlgSScw6IxXSv0l/LuhrDl
	 q07Cmjdcmr6XF0WPuxGe+66Iuh8DVdzxsyV82e/YsqXh6JG1fIaiKpTfgsLOvu8TkCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=69seXlxx47Pe4CmtXOuMKUgzB79be9uzLa4jIZuQUnk=;
	b=LdLAOPngNPigE4LR4YBi2wDrOblWL6TCqH7XeCKF+YwA516GSZbv0zUO5oorKl7Z5BLs
	 zj3vPuIvxSpzcwnn02cVv6WCez0YOL1AN1MDMdmUglrJwTWjJoAW1izpGwQoou9pdp+kq
	 w4lmyzx1+9quZQ6la0+rMxST/70gA1OjVvYPAKp+z0dvNss9iUAtMvhMPpZrN0DE3WPaP
	 x2j/7B4glcb9A4CY75MzITpVts4kxr+rPSWSwRzAppaFcMKnvCPQxo+2bAdpqNQUFY710
	 WLAluzoQRzEY1Fj5UDAsrScLo7PA6w99J83xt3UV9++U8vOLl7elX7iCmLLPTqkkudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUzohqD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1853A606A31A;
	Wed, 23 Dec 2026 01:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUzohqD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540421F000D9;
	Wed, 23 Dec 2026 01:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988694;
	bh=69seXlxx47Pe4CmtXOuMKUgzB79be9uzLa4jIZuQUnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUzohqD+PQq93CwnzfBD84MJbKYcouCHnxNVIZVILg7ntKHH5lZimqKicxfEQiNvZ
	 KiIIoY4bkpvAMKhlraLL1Kl4DO/SAZGTsAZJZmybFl6TNtoaAXsa786I2xZkFKKPfP
	 9MQeA4NHiwI4gCLgv+ECdvKMLhFgYsB+WRCPYbtKPbsZiuB/7ONwD6BD7WLIkf44CU
	 5e1j5ou2NPbhdvStHXadQJnLEBczxlj+YkERbWEuazCYjrMkjurKgn0WlkLMmQw7uP
	 fe330UZqcducNzGt577+DuDacFKwFzC2SW3B6q/CNW9NN0mkV1wewm42vF85XYiePS
	 kPr64dxNQuuSg==
Message-ID: <sashiko-outbox-285230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil:
 convert to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223010715.2061076-1-julius@bairaktaris.de>
References: <20261223010715.2061076-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 01:18:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: remoteproc: required uses interrupts-extended,
  not interrupts
- [Medium] dt-bindings: remoteproc: unconditionally requires
  wcss_aon_reset on QCS404
- [Medium] dt-bindings: remoteproc: unconditionally requires rmb reg
  region on QCS404
- [Low] dt-bindings: remoteproc: cx-supply not disallowed on
  qcom,ipq8074-wcss-pil
- [Low] dt-bindings: remoteproc: non-canonical order puts interrupts
  before clocks
- [Low] dt-bindings: remoteproc: qcom,halt-regs erroneously references
  TCSR_MUTEX
- [Low] dt-bindings: remoteproc: standalone device schema omits examples
  section
--

commit 55027aaef3c5cd7ec820344c89de7a5eea1f4afb
Author: Alexandru Gagniuc <mr.nuke.me@gmail.com>

dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema

This commit converts the Qualcomm IPQ8074 and QCS404 WCSS Peripheral Image
Loader bindings from free-form text (qcom,q6v5.txt) to DT schema YAML
(qcom,ipq8074-wcss-pil.yaml).

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wc=
ss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcs=
s-pil.yaml
> new file mode 100644
> index 0000000000000..87073a599aa45
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.=
yaml
> @@ -0,0 +1,161 @@

[ ... ]

> +  reg:
> +    maxItems: 2
> +
> +  reg-names:
> +    items:
> +      - const: qdsp6
> +      - const: rmb

[Severity: Medium]
Should reg and reg-names allow a single qdsp6 region for
qcom,qcs404-wcss-pil?

In drivers/remoteproc/qcom_q6v5_wcss.c, q6v5_wcss_init_mmio() only maps
the rmb region for WCSS_IPQ8074, and arch/arm64/boot/dts/qcom/qcs404.dtsi
only provides one register block.  Requiring both qdsp6 and rmb at the
top level rejects valid QCS404 nodes under dtbs_check.  Top-level reg
and reg-names could allow 1 to 2 items and narrow per compatible in
allOf.

> +
> +  interrupts:
> +    maxItems: 5
> +
> +  interrupt-names:
> +    items:
> +      - const: wdog
> +      - const: fatal
> +      - const: ready
> +      - const: handover
> +      - const: stop-ack
> +
> +  resets:
> +    maxItems: 3
> +
> +  reset-names:
> +    items:
> +      - const: wcss_aon_reset
> +      - const: wcss_reset
> +      - const: wcss_q6_reset

[Severity: Medium]
Does requiring wcss_aon_reset unconditionally reject valid
qcom,qcs404-wcss-pil nodes?

In drivers/remoteproc/qcom_q6v5_wcss.c, wcss_qcs404_res_init sets
aon_reset_required to false and q6v5_wcss_init_reset() only requests
wcss_reset and wcss_q6_reset on QCS404.  Setting maxItems to 3 with
three fixed reset-names at the top level fails dtbs_check on any QCS404
node.  Allowing 2 to 3 items at the top level and narrowing in allOf
would match both platforms.

> +
> +  clocks:
> +    maxItems: 10
> +
> +  clock-names:
> +    maxItems: 10

[Severity: Low]
Can clocks and clock-names be placed before interrupts and
interrupt-names to match the canonical property order used across DT
bindings?

[ ... ]

> +  qcom,halt-regs:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    description:
> +      A phandle reference to a syscon representing TCSR followed by the =
three
> +      offsets within syscon for q6, wcss and nc halt registers.
> +    items:
> +      - items:
> +          - description: phandle to TCSR_MUTEX registers
> +          - description: offset to the Q6 halt register
> +          - description: offset to the wcss halt register
> +          - description: offset to the nc halt register

[Severity: Low]
Should item 0 of qcom,halt-regs describe the TCSR syscon region instead
of TCSR_MUTEX registers?

In drivers/remoteproc/qcom_q6v5_wcss.c, q6v5_wcss_init_mmio() passes
this phandle to syscon_node_to_regmap().  In ipq8074.dtsi and
qcs404.dtsi, tcsr_mutex is a separate qcom,tcsr-mutex hwlock node
without a syscon compatible, so pointing qcom,halt-regs at it fails
probe.

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts-extended
> +  - interrupt-names
> +  - resets
> +  - reset-names
> +  - memory-region
> +  - qcom,halt-regs
> +  - qcom,smem-states
> +  - qcom,smem-state-names

[Severity: Medium]
Should required list interrupts instead of interrupts-extended?

The properties section defines interrupts rather than
interrupts-extended, and writing-schema.rst expects required to match
properties.  In dtschema, requiring interrupts permits either interrupts
or interrupts-extended, whereas requiring interrupts-extended directly
rejects valid DT nodes that use interrupts.

> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,ipq8074-wcss-pil
> +    then:
> +      properties:
> +        qcom,smem-states:
> +          items:
> +            - description: Shutdown Q6
> +            - description: Stop Q6
> +        qcom,smem-state-names:
> +          items:
> +            - const: shutdown
> +            - const: stop
> +        clock-names: false
> +        clocks: false

[Severity: Low]
Should cx-supply also be set to false for qcom,ipq8074-wcss-pil?

In drivers/remoteproc/qcom_q6v5_wcss.c, q6v5_wcss_probe() only calls
q6v5_wcss_init_regulator() for WCSS_QCS404 alongside
q6v5_wcss_init_clock(), so cx-supply is unused on IPQ8074.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Can an examples section be included here?

Neither qcom,ipq8074-wcss-pil nor qcom,qcs404-wcss-pil is used in any
in-tree DTS file, so without an example dt_binding_check and dtbs_check
never validate any concrete node against this schema.  An IPQ8074
example does not depend on unmerged clock headers because it disallows
clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223010715.2061=
076-1-julius@bairaktaris.de?part=3D1
