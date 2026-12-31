Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703855;
	b=PCPxyHlE4vxoSPt+BV1nnCUGQT9X0X0t92FY/ROa0DTHrbo4Xx+EiLSsq5wK+RcS726M
	 hD+kh7A/Ed4qNzNaFbMIua0a4G+KMJ//MdShsj/6Yt26XYeHSH3FL9cUgKJzD5yYX63ej
	 XuT7HupUhYP94GRbsjpgD3ylsFyEfgE1aruKeuoKjSrm9nHcbJ8nu/plTSKHBEzc7xBHL
	 Ce6MIO8SPq8CBy8Gqdn+hC2dSfb+8GmB7KyoRLYTGy+K6gcE031Ci/l32HcADeHK8+2BE
	 DUR363saGaxbAE5ilpcbwrcnD+jCvodjkCT1gDMaseXmxlK6BBslNzVJ/KrZNYyx8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703855;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IQLGotY7HKcOWLqjUqPEduQDv1aGdl3PnKGjWy4l/fE=;
	b=Z8Rf8ujbMb8+qgpp55O9KxeRPK7THhf3oz5BeZpxm4XJNxutnuVh7r8czMTBagog+9bz
	 ZEqUDXX+6UsP9sowMN5YEju7H2nz5RUOVWC3Hyhv+0txsQQ1Np1HVR8JafjhB1wJycwQn
	 rRgrGYI2AG4P1+ERm8f/3DhhQyaiUxmC+Rl7wJQ3G/BLYPWNRmVhEuoI9euJIINRwdK6Z
	 4ZjiMXdp/BO1Do5p5aZBPcF/DEsw7MrpBsIENy51UMlDFZFQ1I6UWoS/Q1QdX4LN/ND6M
	 tijM9dx3pFSWQCE54UD5DDKuq3jnRwYr0lFcYiBCbyYyhsWTa80Ec7nHqUlmmVGd77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYSXwngu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B3A606A31F;
	Thu, 31 Dec 2026 07:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYSXwngu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8491F000DA;
	Thu, 31 Dec 2026 07:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703854;
	bh=IQLGotY7HKcOWLqjUqPEduQDv1aGdl3PnKGjWy4l/fE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KYSXwngu0rWmf2i/RTuoJD9DzGudJbCJB4jzOOh46oUwd5qY0qph5odXSn9Lc6JEw
	 SQkOQRR2OqTpGRf3vhdCj/+fzXRGz3oAdYO9rBr0atn385Bh3/2FqrOr89wLC0sQBS
	 cliSn6SNucRPlCr5afSpntFiqoLlAVrhRPra6W6lU8VH2GyyaNp2B/Laa6mXI4TTma
	 5vaUCTe8frNsweHK5FO4K5hjvV7EcPEBBtgpwk5+kJYz05kG2SojdrfvKDpTRspSNh
	 NCnmPIWjoa98GOeb5PYt2s4Y6RQVDdRzKY/83hc3bC34Li7G/VejehOj+zEknU+4Wd
	 cfA+mJq+X5mpA==
Date: Thu, 31 Dec 2026 08:57:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexandru Gagniuc <mr.nuke.me@gmail.com>, linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil:
 convert to DT schema
Message-ID: <20261231-lucky-platypus-of-tempering-a78dc0@quoll>
References: <20261228131600.pil-v4-1-julius@bairaktaris.de>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228131600.pil-v4-1-julius@bairaktaris.de>

On Mon, Dec 28, 2026 at 02:15:44PM +0100, Julius Bairaktaris wrote:
> From: Alexandru Gagniuc <mr.nuke.me@gmail.com>
> 
> Convert the QCS404 and IPQ WCSS Peripheral Image Loader bindings to DT
> schema.
> 
> The text describes the registers, resets and smem states of both SoCs as
> the same. IPQ8074 nodes have two smem states, "shutdown" and "stop", and
> QCS404 has only "stop". The driver uses the "rmb" registers and
> wcss_aon_reset only on IPQ8074.

I don't understand if you are describing changes to the binding or just
LLM-produced description of existing state. Please be specific.

> 
> "q6dsp" and the second "gcc_abhs_cbcr" in the text are mistakes: the

There is "no gcc_abhs_cbcr" reg or did you speak about something else
now?

> driver asks for "qdsp6" and for ten different clocks. smd-edge is dropped
> because the driver only adds a glink edge.
> 
> The example is based on the node that ipq6018.dtsi had while it used this
> compatible.
> 
> Signed-off-by: Alexandru Gagniuc <mr.nuke.me@gmail.com>
> [julius: describe registers and resets per SoC, require interrupts and
>  resets, allow a single smem state, reject cx-supply on IPQ8074, correct
>  the descriptions, add the example]
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> I resend this for Alexandru, who agreed to it. It was 2/9 of his IPQ9574
> series, applied in July and dropped again. The failure that Rob reported
> came from the example in 4/9, which uses clock IDs that 3/9 adds, and 3/9
> was not applied. This patch passes dt_binding_check on its own.
> 
> I used Claude (Anthropic) to help write these patches.
> 
> Changes in v4, the first six from Sashiko's review of v3:
> - One register block and two resets on QCS404. v3 rejected such a node.
> - Require interrupts instead of interrupts-extended, which allows both
>   (Krzysztof as well).
> - Reject cx-supply on IPQ8074.
> - qcom,halt-regs points to the TCSR syscon, not to TCSR_MUTEX.
> - Put the clocks before the interrupts.
> - Add an example.
> - Title and descriptions cover QCS404, glink-edge has
>   "unevaluatedProperties: false".
> - Name the differences to the text binding in the commit message.
> - Drop Krzysztof's Reviewed-by, the schema changed too much.
> 
> v3: https://lore.kernel.org/r/20261223010715.2061076-1-julius@bairaktaris.de
> v2: https://lore.kernel.org/r/20260109043352.3072933-3-mr.nuke.me@gmail.com
> v1: https://lore.kernel.org/r/20251219043425.888585-1-mr.nuke.me@gmail.com
> 
>  .../remoteproc/qcom,ipq8074-wcss-pil.yaml     | 221 ++++++++++++++++++
>  .../bindings/remoteproc/qcom,q6v5.txt         | 102 --------
>  2 files changed, 221 insertions(+), 102 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
>  delete mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
> 
> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
> new file mode 100644
> index 0000000000000..2a48809bf0d53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
> @@ -0,0 +1,221 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/remoteproc/qcom,ipq8074-wcss-pil.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm WCSS Peripheral Image Loader
> +
> +maintainers:
> +  - Bjorn Andersson <andersson@kernel.org>
> +  - Alexandru Gagniuc <mr.nuke.me@gmail.com>
> +
> +description:
> +  Loads and boots the firmware of the Hexagon core in the Wi-Fi subsystem (WCSS)
> +  of Qualcomm IPQ and QCS404 SoCs.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,ipq8074-wcss-pil
> +      - qcom,qcs404-wcss-pil
> +
> +  reg:
> +    minItems: 1
> +    maxItems: 2
> +
> +  reg-names:
> +    minItems: 1
> +    items:
> +      - const: qdsp6
> +      - const: rmb

So qdsp6 and rmb are here, so why are they wrong according to your
commit msg?

> +
> +  clocks:
> +    maxItems: 10
> +
> +  clock-names:
> +    maxItems: 10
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
> +  cx-supply:
> +    description:
> +      reference to the regulators used for the booting of the Hexagon core
> +
> +  resets:
> +    minItems: 2

This is a change in the binding, not explained in the commit msg why.

> +    maxItems: 3
> +
> +  reset-names:
> +    minItems: 2
> +    maxItems: 3
> +
> +  memory-region:
> +    maxItems: 1
> +
> +  qcom,halt-regs:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    description:
> +      A phandle reference to a syscon representing TCSR followed by the three
> +      offsets within syscon for q6, wcss and nc halt registers.
> +    items:
> +      - items:
> +          - description: phandle to TCSR syscon region
> +          - description: offset to the Q6 halt register
> +          - description: offset to the wcss halt register
> +          - description: offset to the nc halt register
> +
> +  qcom,smem-states:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    minItems: 1
> +    maxItems: 2
> +    description: States used by the AP to signal the remote processor
> +
> +  qcom,smem-state-names:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      Names of the states used by the AP to signal the remote processor
> +
> +  glink-edge:
> +    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
> +    description:
> +      Qualcomm G-Link subnode which represents communication edge, channels
> +      and devices related to the WCSS.
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +  - resets
> +  - reset-names
> +  - memory-region
> +  - qcom,halt-regs
> +  - qcom,smem-states
> +  - qcom,smem-state-names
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
> +        reg:
> +          minItems: 2
> +        reg-names:
> +          minItems: 2
> +        clocks: false
> +        clock-names: false
> +        cx-supply: false
> +        resets:
> +          minItems: 3
> +        reset-names:
> +          items:
> +            - const: wcss_aon_reset
> +            - const: wcss_reset
> +            - const: wcss_q6_reset
> +        qcom,smem-states:
> +          items:
> +            - description: Shutdown Q6
> +            - description: Stop Q6
> +        qcom,smem-state-names:
> +          items:
> +            - const: shutdown
> +            - const: stop
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,qcs404-wcss-pil
> +    then:
> +      properties:
> +        reg:
> +          maxItems: 1
> +        reg-names:
> +          maxItems: 1
> +        clock-names:
> +          items:
> +            - const: xo
> +            - const: gcc_abhs_cbcr
> +            - const: gcc_axim_cbcr
> +            - const: lcc_ahbfabric_cbc
> +            - const: tcsr_lcc_cbc
> +            - const: lcc_abhs_cbc
> +            - const: lcc_tcm_slave_cbc
> +            - const: lcc_abhm_cbc
> +            - const: lcc_axim_cbc
> +            - const: lcc_bcr_sleep
> +        resets:
> +          maxItems: 2
> +        reset-names:
> +          items:
> +            - const: wcss_reset
> +            - const: wcss_q6_reset
> +        qcom,smem-states:
> +          maxItems: 1
> +        qcom,smem-state-names:
> +          items:
> +            - const: stop
> +      required:
> +        - clocks
> +        - clock-names
> +        - cx-supply

qcom,halt-regs are required

Best regards,
Krzysztof

