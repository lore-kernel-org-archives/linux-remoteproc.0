Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464501;
	b=cQPgolUu1FNdZR5McKVWonKbV67yeWKH1mJYYfU1ILDfZ8jIXzHtpf78ZxFmY5MjygKH
	 pm93u3cpaQnzFO7C4XD8BSAmkgUsos9MSDPtgIzQuEywfHvJAsuDzMzYCkh6EPi3Gp/Xk
	 Y4tYqL2ovaTLsQi94+TE1SK8vMEFxV3QnxpQisea1doATEnhNP1gGDbLLxmLJtndTCAUV
	 KlRrO2wlOkDNmouZINCwZe7NKiFj1RsmFsQW9pnFjEossqcSHqn9czA6D0q20ax+bOoHg
	 Pd7MYMGQaHm5xxvwACVfdwcnGamVLe1I11el5LIGxxOmxz+ew/AdhEd5kGvB4H9B07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vECRUV8085ZTDj9tKTVGd5qZcNibnEDB/npxq13mbME=;
	b=xnYymQUjEwKuymOj3j246djexyKJQKzBuldLzrbC2N2khnecG5GcHpp2alw0Y42NQ17Y
	 AdQJ1W/j97w5RE72daI5ceOgM/nOgU+fb0NWKuHhT2vCxFGEg/I7pK3AbqUIES1EY4zus
	 UwZQN2ZHCz+lqLWW9KtG6GV5QCx5HDo8Rqf3A0HXpUrIymqAWoKWPdMoX8pqpe98U7muJ
	 cAm5QaVDWhOWwCNDpG8XA+TUP9fP8ujH7PWI6P/oMHIszvZd0f5YHSRngM3B9CdLxx8Ab
	 B54AyTsJ6aY1dg6azNvBvWdLAoeYGHnOEbOrxZ1ccn4BZk7kPsob9SpXPVwiQz7TWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/eiaIF5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01D1606A31F;
	Mon, 28 Dec 2026 13:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/eiaIF5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FABD1F000D9;
	Mon, 28 Dec 2026 13:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798464501;
	bh=vECRUV8085ZTDj9tKTVGd5qZcNibnEDB/npxq13mbME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/eiaIF53tBQPVIt+DYYzIjlmg85PZjPu9AVCMK7xzxOBk7rVI9UT+9mNIxgKpqsL
	 XANUsLqCVJA25B21gqng19dH6hJVFdiU0RvW9AhLld4te4BFOKCU83FjFajGhpZwww
	 SqhzxW2GeB0iFK+0RYTS0seb0Ird17cSTDuEoQH5lNMiIIJ+AdIy42x4bU87tqjYch
	 OmbN6BtyJU+DM2WBC9xmAd3+IDNDrxBKgh7RdCQ0k+CWKOhxUHYjymH0WSBj4mR3PT
	 jGgZPQFZI2wmUN7+8g/MLgckySddDchbz4WpcJCCqdriBxKOr9zk51ap1BbG63O0mS
	 7D0wQYBEvD1+w==
Message-ID: <sashiko-outbox-290480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil:
 convert to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228131600.pil-v4-1-julius@bairaktaris.de>
References: <20261228131600.pil-v4-1-julius@bairaktaris.de>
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
Date: Mon, 28 Dec 2026 13:28:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: remoteproc: split divergent IPQ8074 and QCS404 WCSS
  schemas
- [Low] dt-bindings: remoteproc: add items for clocks/interrupts, trim
  halt-regs text
--

commit cf72d55dba994eb5c2ad63a3aa905402bac28d04
Author: Alexandru Gagniuc <mr.nuke.me@gmail.com>

dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema

This commit converts the legacy qcom,q6v5.txt remoteproc binding for
qcom,ipq8074-wcss-pil and qcom,qcs404-wcss-pil into a new DT schema file,
qcom,ipq8074-wcss-pil.yaml, and removes the old text file.

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wc=
ss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcs=
s-pil.yaml
> new file mode 100644
> index 0000000000000..2a48809bf0d53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.=
yaml

[ ... ]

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

[ ... ]

> +  qcom,halt-regs:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    description:
> +      A phandle reference to a syscon representing TCSR followed by the =
three
> +      offsets within syscon for q6, wcss and nc halt registers.
> +    items:
> +      - items:
> +          - description: phandle to TCSR syscon region
> +          - description: offset to the Q6 halt register
> +          - description: offset to the wcss halt register
> +          - description: offset to the nc halt register

[Severity: Low]
Should clocks and interrupts list their fixed entries with per-entry
descriptions under items instead of bare maxItems?  interrupts always has
five fixed entries matching interrupt-names, and clocks has ten fixed
entries on QCS404, as in sibling bindings like qcom,qcs404-cdsp-pil.yaml.

In addition, the description of qcom,halt-regs restates the entry count and
the three register offsets that are already described in its items list
below.

[ ... ]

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

[ ... ]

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

[ ... ]

> +      required:
> +        - clocks
> +        - clock-names
> +        - cx-supply

[Severity: Low]
Would it be cleaner to split qcom,ipq8074-wcss-pil and qcom,qcs404-wcss-pil
into separate schema files instead of combining them under allOf?

Nine properties differ between the two SoCs, with clocks, clock-names and
cx-supply forbidden on IPQ8074 but required on QCS404.  This forces loose
top-level bounds and two large mutually exclusive if/then blocks.

Splitting into qcom,ipq8074-wcss-pil.yaml and qcom,qcs404-wcss-pil.yaml
would match sibling bindings such as qcom,qcs404-cdsp-pil.yaml and
qcom,msm8916-mss-pil.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228131600.pil-=
v4-1-julius@bairaktaris.de?part=3D1
