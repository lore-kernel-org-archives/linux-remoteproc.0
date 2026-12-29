Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534526;
	b=QmXVz+c9MvjDctuMO/zKntX1H5XDokY/DEjlj1mpwXak9kKfF/V8Y/sDawvf3OfZgNCz
	 Kdxo2XmlmoeYNgZZ3RgVgwoFvdFEbZwRR2b0FvPOdMi85I8HjL8rR+cqEQSttIr6rqIBC
	 lMhEcUjcaEPGe0piSshpbh8xS3UdaYhiBu71XV9CGrYYxqskoErKpI+ReqboUtlIE3GeM
	 qmu9a1UKU10elmYBmry/28iBlEzZaFICfg0v1oGk4iAwNus/YhuPX3ld7IvC1TNogEbQW
	 DxUQRri6W4Ra1mkemVt1iNNpGLw9uonaVQw8iVbduvz1/uqWMH1pwh4ZsZ//pgKe1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534526;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=AvYYPxNjiS2kqyQsUZcZBBbeupc7cf7CCaFzEf76pG8=;
	b=ybuXt094z48G+TVHals6hemjlnlYRjFi4/woUzYLqLoWu2Vh2n7acA0X6idDJHz9J5ql
	 CSp/6N8wnty78Jofw4jcSOXAleVpGJs6qqptgKDUuz3jByIzsq/IwrTE1FSlUgVSOr6Vc
	 nhywD/OA5uxatBZMAsP6FukD00Ms0MF9FZIIB4/dZY5Z7tbb/r8E5y8EDNcRh2GNbZK11
	 77Z690dk2TzTBdTLDhUy296IoRwL65q5jLQiPrFYYr/eCeIol3xSES57/FAwvwOVwy7qg
	 tEcj7pnJ5pJz05Mf4j/LyL1DTi3/rihGsAEz0kiiBWrNeLS6qTOdBYbTlVOdoxGc3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8H0pgos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65888606A68E;
	Tue, 29 Dec 2026 08:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8H0pgos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF08D1F000D9;
	Tue, 29 Dec 2026 08:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534526;
	bh=AvYYPxNjiS2kqyQsUZcZBBbeupc7cf7CCaFzEf76pG8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=k8H0pgoswsQqm4UhhXRWuz5SQqUl3ThqReIOmllr7hUee75zVHKGsVW4tMQFXVtLO
	 rcNulFViB+PmCUboWwnWHkHzUnPqQ/mXMC/+2rnW53aEFFxZMkXJgAu03RPa5Pfwzm
	 osfsXomCCf2FfCOBovre39Rd1kPGxI3gMJU/fTtem+l/340pqm14D0kwVxLcVaAiLz
	 dhXvlKGriYrPCOjLJY2RHpL5VHRecNpXUaHgRNBoExgfpUHlTyROcLkrGCDb7G/AbA
	 k9pmHdUE5m21Ar3FXHb7834wtXo2xdNo+/o7XYhv15/zEygVDNKr4lxc3GI4wqMs0s
	 xxv0jOLx7YU+w==
Message-ID: <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
Date: Tue, 29 Dec 2026 09:55:17 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil:
 convert to DT schema
To: Julius Bairaktaris <julius@bairaktaris.de>,
 Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexandru Gagniuc
 <mr.nuke.me@gmail.com>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261228131600.pil-v4-1-julius@bairaktaris.de>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261228131600.pil-v4-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 28/12/2026 14:15, Julius Bairaktaris wrote:
> From: Alexandru Gagniuc <mr.nuke.me@gmail.com>
> 
> Convert the QCS404 and IPQ WCSS Peripheral Image Loader bindings to DT
> schema.
> 
> The text describes the registers, resets and smem states of both SoCs as
> the same. IPQ8074 nodes have two smem states, "shutdown" and "stop", and
> QCS404 has only "stop". The driver uses the "rmb" registers and
> wcss_aon_reset only on IPQ8074.
> 
> "q6dsp" and the second "gcc_abhs_cbcr" in the text are mistakes: the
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

https://lore.kernel.org/all/20260109043352.3072933-3-mr.nuke.me@gmail.com/

It was reviewed, are these above reasons to drop review?

Best regards,
Krzysztof
